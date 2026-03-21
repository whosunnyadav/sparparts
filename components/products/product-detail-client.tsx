'use client'

import { useState } from 'react'
import Image from 'next/image'
import Link from 'next/link'
import { ShoppingCart, Zap, ChevronRight, CheckCircle, XCircle } from 'lucide-react'
import toast from 'react-hot-toast'
import { useCartStore } from '@/store/cart-store'
import { formatINR, discountPercent, formatDate } from '@/lib/utils'
import { StarRating } from '@/components/ui/star-rating'
import { Badge } from '@/components/ui/badge'
import { Button } from '@/components/ui/button'
import type { Product, Review } from '@/types'

interface Props {
  product: Product
  reviews: Review[]
}

export function ProductDetailClient({ product, reviews }: Props) {
  const [selectedImage, setSelectedImage] = useState(0)
  const [quantity, setQuantity] = useState(1)
  const { addItem, setCartOpen } = useCartStore()

  const discount = discountPercent(product.mrp, product.price)
  const inStock = product.stock_quantity > 0

  const handleAddToCart = () => {
    addItem(product, quantity)
    toast.success(`${product.name} added to cart`)
    setCartOpen(true)
  }

  const handleBuyNow = () => {
    addItem(product, quantity)
    window.location.href = '/checkout'
  }

  // Rating distribution
  const ratingDist = [5, 4, 3, 2, 1].map((r) => ({
    star: r,
    count: reviews.filter((rv) => rv.rating === r).length,
  }))

  return (
    <>
      {/* Breadcrumb */}
      <nav className="flex items-center gap-1 text-sm text-gray-500 mb-6">
        <Link href="/" className="hover:text-brand-600">Home</Link>
        <ChevronRight size={14} />
        <Link href="/products" className="hover:text-brand-600">Products</Link>
        {product.categories && (
          <>
            <ChevronRight size={14} />
            <Link
              href={`/products?category=${product.categories.slug}`}
              className="hover:text-brand-600"
            >
              {product.categories.name}
            </Link>
          </>
        )}
        <ChevronRight size={14} />
        <span className="text-gray-900 truncate max-w-xs">{product.name}</span>
      </nav>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-10">
        {/* Image Gallery */}
        <div className="space-y-3">
          <div className="relative aspect-square rounded-xl overflow-hidden bg-gray-50 border border-gray-100">
            {product.images[selectedImage] ? (
              <Image
                src={product.images[selectedImage]}
                alt={product.name}
                fill
                className="object-cover"
                sizes="(max-width: 1024px) 100vw, 50vw"
                priority
              />
            ) : (
              <div className="w-full h-full flex items-center justify-center text-8xl text-gray-200">
                🔧
              </div>
            )}
            {discount > 0 && (
              <span className="absolute top-3 left-3 bg-green-500 text-white text-sm font-bold px-3 py-1 rounded-full">
                {discount}% OFF
              </span>
            )}
          </div>
          {product.images.length > 1 && (
            <div className="flex gap-2 overflow-x-auto">
              {product.images.map((img, i) => (
                <button
                  key={i}
                  onClick={() => setSelectedImage(i)}
                  className={`relative w-20 h-20 flex-shrink-0 rounded-lg overflow-hidden border-2 transition-colors ${
                    selectedImage === i
                      ? 'border-brand-500'
                      : 'border-transparent'
                  }`}
                >
                  <Image
                    src={img}
                    alt={`${product.name} view ${i + 1}`}
                    fill
                    className="object-cover"
                  />
                </button>
              ))}
            </div>
          )}
        </div>

        {/* Product Info */}
        <div className="space-y-4">
          <div>
            <p className="text-sm text-brand-600 font-medium">{product.brand}</p>
            <h1 className="text-2xl font-bold text-gray-900 mt-1">{product.name}</h1>
            <p className="text-xs text-gray-400 mt-1">SKU: {product.sku}</p>
          </div>

          {product.rating > 0 && (
            <StarRating rating={product.rating} count={product.review_count} size="md" />
          )}

          {/* Price */}
          <div className="flex items-baseline gap-3">
            <span className="text-3xl font-bold text-gray-900">
              {formatINR(product.price)}
            </span>
            {discount > 0 && (
              <>
                <span className="text-lg text-gray-400 line-through">
                  {formatINR(product.mrp)}
                </span>
                <Badge variant="success">{discount}% off</Badge>
              </>
            )}
          </div>

          {/* Stock */}
          <div className="flex items-center gap-2">
            {inStock ? (
              <>
                <CheckCircle size={16} className="text-green-500" />
                <span className="text-sm text-green-600 font-medium">
                  In Stock
                  {product.stock_quantity <= 10 && (
                    <span className="text-orange-500 ml-1">
                      (Only {product.stock_quantity} left)
                    </span>
                  )}
                </span>
              </>
            ) : (
              <>
                <XCircle size={16} className="text-red-500" />
                <span className="text-sm text-red-600 font-medium">Out of Stock</span>
              </>
            )}
          </div>

          {/* Qty + CTA */}
          {inStock && (
            <div className="space-y-3 pt-2">
              <div className="flex items-center gap-3">
                <span className="text-sm font-medium text-gray-700">Quantity:</span>
                <div className="flex items-center border border-gray-300 rounded-lg overflow-hidden">
                  <button
                    onClick={() => setQuantity(Math.max(1, quantity - 1))}
                    className="w-9 h-9 flex items-center justify-center hover:bg-gray-100"
                  >
                    −
                  </button>
                  <span className="w-10 text-center text-sm font-medium">
                    {quantity}
                  </span>
                  <button
                    onClick={() =>
                      setQuantity(Math.min(product.stock_quantity, quantity + 1))
                    }
                    className="w-9 h-9 flex items-center justify-center hover:bg-gray-100"
                  >
                    +
                  </button>
                </div>
              </div>
              <div className="flex gap-3">
                <Button
                  size="lg"
                  className="flex-1"
                  onClick={handleAddToCart}
                >
                  <ShoppingCart size={18} />
                  Add to Cart
                </Button>
                <Button
                  size="lg"
                  variant="secondary"
                  className="flex-1"
                  onClick={handleBuyNow}
                >
                  <Zap size={18} />
                  Buy Now
                </Button>
              </div>
            </div>
          )}

          {/* Compatible models */}
          {product.compatible_models?.length > 0 && (
            <div className="pt-2 border-t border-gray-100">
              <p className="text-sm font-medium text-gray-700 mb-2">
                Compatible with:
              </p>
              <div className="flex flex-wrap gap-2">
                {product.compatible_models.map((model) => (
                  <span
                    key={model}
                    className="text-xs bg-gray-100 text-gray-600 px-2.5 py-1 rounded-full"
                  >
                    {model}
                  </span>
                ))}
              </div>
            </div>
          )}

          {/* Trust badges */}
          <div className="grid grid-cols-3 gap-2 pt-2 border-t border-gray-100 text-center text-xs text-gray-500">
            <div className="flex flex-col items-center gap-1">
              <span className="text-lg">🚚</span>Free delivery {'>'}₹499
            </div>
            <div className="flex flex-col items-center gap-1">
              <span className="text-lg">✅</span>Genuine parts
            </div>
            <div className="flex flex-col items-center gap-1">
              <span className="text-lg">↩️</span>7-day returns
            </div>
          </div>
        </div>
      </div>

      {/* Description */}
      <div className="mt-12 pt-8 border-t border-gray-200">
        <h2 className="text-xl font-bold text-gray-900 mb-4">Product Description</h2>
        <p className="text-gray-600 leading-relaxed whitespace-pre-line">
          {product.description}
        </p>

        {/* Specs table */}
        <div className="mt-6">
          <h3 className="font-semibold text-gray-900 mb-3">Specifications</h3>
          <div className="rounded-xl border border-gray-100 overflow-hidden">
            {[
              ['SKU', product.sku],
              ['Brand', product.brand],
              ...(product.weight_grams ? [['Weight', `${product.weight_grams}g`]] : []),
              ['Category', product.categories?.name ?? '—'],
            ].map(([label, value], i) => (
              <div
                key={label}
                className={`flex text-sm ${i % 2 === 0 ? 'bg-gray-50' : 'bg-white'}`}
              >
                <div className="w-40 px-4 py-3 font-medium text-gray-700">{label}</div>
                <div className="flex-1 px-4 py-3 text-gray-600">{value}</div>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Reviews */}
      <div className="mt-12 pt-8 border-t border-gray-200">
        <h2 className="text-xl font-bold text-gray-900 mb-6">
          Customer Reviews ({product.review_count})
        </h2>

        {reviews.length === 0 ? (
          <p className="text-gray-500 text-sm">No reviews yet. Be the first!</p>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            {/* Summary */}
            <div className="text-center">
              <p className="text-6xl font-bold text-gray-900">
                {product.rating.toFixed(1)}
              </p>
              <StarRating
                rating={product.rating}
                size="md"
                className="justify-center mt-2"
              />
              <p className="text-sm text-gray-500 mt-1">
                {product.review_count} reviews
              </p>
              <div className="mt-4 space-y-1">
                {ratingDist.map(({ star, count: c }) => (
                  <div key={star} className="flex items-center gap-2 text-xs">
                    <span className="w-3">{star}★</span>
                    <div className="flex-1 h-2 bg-gray-100 rounded-full overflow-hidden">
                      <div
                        className="h-full bg-amber-400 rounded-full"
                        style={{
                          width:
                            product.review_count > 0
                              ? `${(c / product.review_count) * 100}%`
                              : '0%',
                        }}
                      />
                    </div>
                    <span className="text-gray-500 w-4">{c}</span>
                  </div>
                ))}
              </div>
            </div>

            {/* Review list */}
            <div className="md:col-span-2 space-y-5">
              {reviews.map((rv) => (
                <div key={rv.id} className="border-b border-gray-100 pb-5">
                  <div className="flex items-center gap-3 mb-2">
                    <StarRating rating={rv.rating} />
                    {rv.is_verified_purchase && (
                      <Badge variant="success">Verified Purchase</Badge>
                    )}
                  </div>
                  {rv.title && (
                    <p className="font-medium text-gray-900 text-sm mb-1">{rv.title}</p>
                  )}
                  <p className="text-gray-600 text-sm leading-relaxed">{rv.body}</p>
                  <p className="text-xs text-gray-400 mt-2">
                    {rv.profiles?.name ?? 'Anonymous'} · {formatDate(rv.created_at)}
                  </p>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </>
  )
}
