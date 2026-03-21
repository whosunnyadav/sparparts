import { createClient } from '@/lib/supabase/server'
import { NextRequest, NextResponse } from 'next/server'

// Generate unique order number
function generateOrderNumber(): string {
  const prefix = 'SPP'
  const timestamp = Date.now().toString().slice(-6)
  const random = Math.random().toString(36).substring(2, 6).toUpperCase()
  return `${prefix}${timestamp}${random}`
}

// Calculate shipping fee based on subtotal
function calculateShippingFee(subtotal: number): number {
  const FREE_SHIPPING_THRESHOLD = 499
  const SHIPPING_FEE = 49
  return subtotal >= FREE_SHIPPING_THRESHOLD ? 0 : SHIPPING_FEE
}

interface OrderItem {
  product_id: string
  product_name: string
  product_image: string | null
  quantity: number
  unit_price: number
  subtotal: number
}

interface CreateOrderRequest {
  items: OrderItem[]
  customer_name: string
  customer_email: string
  customer_phone: string
  address: {
    line1: string
    line2?: string
    city: string
    state: string
    pincode: string
  }
  subtotal: number
}

export async function POST(request: NextRequest) {
  try {
    const body: CreateOrderRequest = await request.json()

    // Validate required fields
    if (
      !body.items ||
      !body.customer_name ||
      !body.customer_email ||
      !body.customer_phone ||
      !body.address ||
      body.subtotal === undefined
    ) {
      return NextResponse.json(
        { error: 'Missing required fields' },
        { status: 400 }
      )
    }

    // Validate items array
    if (!Array.isArray(body.items) || body.items.length === 0) {
      return NextResponse.json(
        { error: 'Order must contain at least one item' },
        { status: 400 }
      )
    }

    const supabase = createClient()

    // Calculate shipping and total
    const shippingFee = calculateShippingFee(body.subtotal)
    const total = body.subtotal + shippingFee
    const orderNumber = generateOrderNumber()

    // Start transaction by creating order
    const { data: orderData, error: orderError } = await supabase
      .from('orders')
      .insert({
        order_number: orderNumber,
        customer_name: body.customer_name,
        customer_email: body.customer_email,
        customer_phone: body.customer_phone,
        shipping_address: body.address,
        status: 'pending',
        payment_method: 'cod',
        payment_status: 'pending',
        subtotal: body.subtotal,
        shipping_fee: shippingFee,
        total: total,
      })
      .select()
      .single()

    if (orderError || !orderData) {
      console.error('Error creating order:', orderError)
      return NextResponse.json(
        { error: 'Failed to create order' },
        { status: 500 }
      )
    }

    // Insert order items
    const orderItems = body.items.map((item) => ({
      order_id: orderData.id,
      product_id: item.product_id,
      product_name: item.product_name,
      product_image: item.product_image,
      quantity: item.quantity,
      unit_price: item.unit_price,
      subtotal: item.subtotal,
    }))

    const { error: itemsError } = await supabase
      .from('order_items')
      .insert(orderItems)

    if (itemsError) {
      console.error('Error creating order items:', itemsError)
      // Note: In production, you'd want to rollback the order creation here
      return NextResponse.json(
        { error: 'Failed to add items to order' },
        { status: 500 }
      )
    }

    // Update product stock quantities
    for (const item of body.items) {
      const { data: product } = await supabase
        .from('products')
        .select('stock_quantity')
        .eq('id', item.product_id)
        .single()

      if (product) {
        const newStock = Math.max(0, product.stock_quantity - item.quantity)
        await supabase
          .from('products')
          .update({ stock_quantity: newStock })
          .eq('id', item.product_id)
      }
    }

    return NextResponse.json(
      {
        success: true,
        order_id: orderData.id,
        order_number: orderNumber,
        message: 'Order created successfully. We will contact you soon.',
      },
      { status: 201 }
    )
  } catch (error) {
    console.error('Order creation error:', error)
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    )
  }
}
