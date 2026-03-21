'use client'

import { useState, useEffect } from 'react'
import Link from 'next/link'
import Image from 'next/image'
import { createClient } from '@/lib/supabase/client'
import { formatINR } from '@/lib/utils'
import { Button } from '@/components/ui/button'
import { Check, Loader2, ArrowLeft, Truck, Clock, Package } from 'lucide-react'
import type { Order } from '@/types'

interface OrderDetailPageProps {
  params: {
    id: string
  }
}

export default function OrderDetailPage({ params }: OrderDetailPageProps) {
  const [order, setOrder] = useState<Order | null>(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)

  const supabase = createClient()

  useEffect(() => {
    const fetchOrder = async () => {
      try {
        const { data, error: fetchError } = await supabase
          .from('orders')
          .select(`
            *,
            order_items (
              id,
              product_id,
              product_name,
              product_image,
              quantity,
              unit_price,
              subtotal
            )
          `)
          .eq('id', params.id)
          .single()

        if (fetchError || !data) {
          setError('Order not found')
          setOrder(null)
        } else {
          setOrder(data)
        }
      } catch (err) {
        console.error('Error fetching order:', err)
        setError('Failed to load order details')
      } finally {
        setLoading(false)
      }
    }

    fetchOrder()
  }, [params.id, supabase])

  if (loading) {
    return (
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16 text-center">
        <Loader2 size={48} className="animate-spin mx-auto text-brand-600 mb-4" />
        <p className="text-gray-600">Loading order details...</p>
      </div>
    )
  }

  if (error || !order) {
    return (
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16 text-center">
        <Package size={48} className="mx-auto text-gray-200 mb-4" />
        <h1 className="text-2xl font-bold text-gray-900 mb-2">Order Not Found</h1>
        <p className="text-gray-500 mb-8">{error || 'The order you are looking for does not exist.'}</p>
        <Button asChild>
          <Link href="/orders">View All Orders</Link>
        </Button>
      </div>
    )
  }

  const getStatusIcon = (status: string) => {
    switch (status) {
      case 'pending':
        return <Clock size={20} className="text-yellow-600" />
      case 'confirmed':
      case 'processing':
        return <Package size={20} className="text-blue-600" />
      case 'shipped':
        return <Truck size={20} className="text-cyan-600" />
      case 'delivered':
        return <Check size={20} className="text-green-600" />
      default:
        return null
    }
  }

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'pending':
        return 'bg-yellow-100 text-yellow-700'
      case 'confirmed':
        return 'bg-blue-100 text-blue-700'
      case 'processing':
        return 'bg-purple-100 text-purple-700'
      case 'shipped':
        return 'bg-cyan-100 text-cyan-700'
      case 'delivered':
        return 'bg-green-100 text-green-700'
      case 'cancelled':
        return 'bg-red-100 text-red-700'
      default:
        return 'bg-gray-100 text-gray-700'
    }
  }

  const getStatusMessage = (status: string) => {
    switch (status) {
      case 'pending':
        return 'Your order has been received. We will confirm it soon.'
      case 'confirmed':
        return 'Your order has been confirmed and is being prepared.'
      case 'processing':
        return 'Your order is being packed and prepared for shipment.'
      case 'shipped':
        return 'Your order is on the way! Check back soon for delivery updates.'
      case 'delivered':
        return 'Your order has been delivered. Thank you for your purchase!'
      case 'cancelled':
        return 'This order has been cancelled.'
      default:
        return 'Order status unknown.'
    }
  }

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      {/* Header */}
      <div className="mb-8">
        <Link href="/orders" className="flex items-center gap-2 text-brand-600 hover:text-brand-700 mb-4">
          <ArrowLeft size={18} />
          Back to orders
        </Link>
        <h1 className="text-3xl font-bold text-gray-900">Order {order.order_number}</h1>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Main Content */}
        <div className="lg:col-span-2 space-y-6">
          {/* Status Card */}
          <div className="bg-white rounded-xl border border-gray-100 p-6">
            <div className="flex items-center gap-4 mb-4">
              {getStatusIcon(order.status)}
              <div>
                <span className={`inline-block px-3 py-1 text-sm font-medium rounded-full ${getStatusColor(order.status)}`}>
                  {order.status.charAt(0).toUpperCase() + order.status.slice(1)}
                </span>
              </div>
            </div>
            <p className="text-gray-600">{getStatusMessage(order.status)}</p>
          </div>

          {/* Order Items */}
          <div className="bg-white rounded-xl border border-gray-100 p-6">
            <h2 className="text-lg font-bold text-gray-900 mb-4">Order Items</h2>
            <div className="space-y-4">
              {order.order_items && order.order_items.length > 0 ? (
                order.order_items.map((item) => (
                  <div key={item.id} className="flex gap-4 pb-4 border-b border-gray-100 last:border-0 last:pb-0">
                    {item.product_image && (
                      <div className="w-20 h-20 rounded-lg overflow-hidden bg-gray-50 flex-shrink-0">
                        <Image
                          src={item.product_image}
                          alt={item.product_name}
                          width={80}
                          height={80}
                          className="w-full h-full object-cover"
                        />
                      </div>
                    )}
                    <div className="flex-1 min-w-0">
                      <h3 className="font-semibold text-gray-900 line-clamp-2">
                        {item.product_name}
                      </h3>
                      <p className="text-sm text-gray-500 mt-1">
                        Quantity: {item.quantity} × {formatINR(item.unit_price)}
                      </p>
                    </div>
                    <div className="text-right flex-shrink-0">
                      <p className="font-bold text-gray-900">{formatINR(item.subtotal)}</p>
                    </div>
                  </div>
                ))
              ) : (
                <p className="text-gray-500">No items in this order</p>
              )}
            </div>
          </div>

          {/* Shipping Address */}
          <div className="bg-white rounded-xl border border-gray-100 p-6">
            <h2 className="text-lg font-bold text-gray-900 mb-4">Shipping Address</h2>
            <div className="text-gray-700 space-y-1">
              <p className="font-semibold">{order.customer_name}</p>
              <p>{order.shipping_address?.line1}</p>
              {order.shipping_address?.line2 && <p>{order.shipping_address.line2}</p>}
              <p>
                {order.shipping_address?.city}, {order.shipping_address?.state}{' '}
                {order.shipping_address?.pincode}
              </p>
              <p className="text-sm text-gray-500 pt-2">{order.customer_phone}</p>
            </div>
          </div>
        </div>

        {/* Sidebar */}
        <div className="lg:col-span-1">
          {/* Order Summary */}
          <div className="bg-white rounded-xl border border-gray-100 p-6 sticky top-4">
            <h2 className="text-lg font-bold text-gray-900 mb-4">Order Summary</h2>

            {/* Payment Details */}
            <div className="space-y-3 mb-4 pb-4 border-b border-gray-100">
              <div className="flex justify-between text-sm">
                <span className="text-gray-600">Subtotal</span>
                <span className="text-gray-900">{formatINR(order.subtotal)}</span>
              </div>
              <div className="flex justify-between text-sm">
                <span className="text-gray-600">Shipping</span>
                <span className="text-gray-900">{formatINR(order.shipping_fee)}</span>
              </div>
              <div className="flex justify-between font-semibold">
                <span className="text-gray-900">Total</span>
                <span className="text-lg text-brand-600">{formatINR(order.total)}</span>
              </div>
            </div>

            {/* Payment Method */}
            <div className="space-y-2 mb-6 pb-6 border-b border-gray-100">
              <p className="text-sm text-gray-600">Payment Method</p>
              <p className="font-semibold text-gray-900">
                {order.payment_method === 'cod' ? 'Cash on Delivery' : order.payment_method}
              </p>
              <p className={`text-sm font-medium ${
                order.payment_status === 'paid' ? 'text-green-700' :
                order.payment_status === 'pending' ? 'text-yellow-700' :
                'text-red-700'
              }`}>
                Payment: {order.payment_status.charAt(0).toUpperCase() + order.payment_status.slice(1)}
              </p>
            </div>

            {/* Order Info */}
            <div className="space-y-2 text-sm">
              <div>
                <p className="text-gray-500">Order Number</p>
                <p className="font-mono font-semibold text-gray-900">{order.order_number}</p>
              </div>
              <div>
                <p className="text-gray-500">Order Date</p>
                <p className="text-gray-900">
                  {new Date(order.created_at).toLocaleDateString('en-IN', {
                    year: 'numeric',
                    month: 'long',
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit',
                  })}
                </p>
              </div>
            </div>

            {/* Help */}
            <div className="mt-6 p-3 bg-blue-50 rounded-lg">
              <p className="text-xs text-blue-700">
                <strong>Need help?</strong> Contact our support team at support@spareparts.com
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}
