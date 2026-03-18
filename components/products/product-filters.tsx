'use client'

import { useRouter, useSearchParams } from 'next/navigation'
import { useCallback } from 'react'
import type { Category } from '@/types'

interface ProductFiltersProps {
  categories: Category[]
  brands: string[]
  searchParams: Record<string, string | undefined>
}

export function ProductFilters({
  categories,
  brands,
  searchParams,
}: ProductFiltersProps) {
  const router = useRouter()
  const currentParams = useSearchParams()

  const update = useCallback(
    (key: string, value: string | undefined) => {
      const params = new URLSearchParams(currentParams.toString())
      if (value) {
        params.set(key, value)
      } else {
        params.delete(key)
      }
      params.delete('page') // reset pagination on filter change
      router.push(`/products?${params.toString()}`)
    },
    [router, currentParams]
  )

  const clearAll = () => router.push('/products')

  const hasFilters =
    searchParams.category ||
    searchParams.brand ||
    searchParams.minPrice ||
    searchParams.maxPrice ||
    searchParams.inStock

  return (
    <div className="space-y-6">
      {hasFilters && (
        <button
          onClick={clearAll}
          className="text-sm text-brand-600 hover:underline font-medium"
        >
          Clear all filters
        </button>
      )}

      {/* Categories */}
      <div>
        <h3 className="font-semibold text-gray-900 mb-3 text-sm">Category</h3>
        <ul className="space-y-1.5">
          <li>
            <button
              onClick={() => update('category', undefined)}
              className={`text-sm w-full text-left px-2 py-1 rounded ${
                !searchParams.category
                  ? 'text-brand-600 font-semibold bg-brand-50'
                  : 'text-gray-600 hover:text-brand-600'
              }`}
            >
              All Categories
            </button>
          </li>
          {categories.map((cat) => (
            <li key={cat.id}>
              <button
                onClick={() => update('category', cat.slug)}
                className={`text-sm w-full text-left px-2 py-1 rounded ${
                  searchParams.category === cat.slug
                    ? 'text-brand-600 font-semibold bg-brand-50'
                    : 'text-gray-600 hover:text-brand-600'
                }`}
              >
                {cat.name}
              </button>
            </li>
          ))}
        </ul>
      </div>

      {/* Brands */}
      <div>
        <h3 className="font-semibold text-gray-900 mb-3 text-sm">Brand</h3>
        <ul className="space-y-1.5">
          {brands.map((brand) => (
            <li key={brand} className="flex items-center gap-2">
              <input
                type="checkbox"
                id={`brand-${brand}`}
                checked={searchParams.brand === brand}
                onChange={(e) => update('brand', e.target.checked ? brand : undefined)}
                className="rounded border-gray-300 text-brand-500 focus:ring-brand-500"
              />
              <label
                htmlFor={`brand-${brand}`}
                className="text-sm text-gray-600 cursor-pointer"
              >
                {brand}
              </label>
            </li>
          ))}
        </ul>
      </div>

      {/* Price Range */}
      <div>
        <h3 className="font-semibold text-gray-900 mb-3 text-sm">Price Range</h3>
        <div className="flex items-center gap-2">
          <input
            type="number"
            placeholder="Min ₹"
            defaultValue={searchParams.minPrice}
            onBlur={(e) => update('minPrice', e.target.value || undefined)}
            className="w-full h-9 rounded-lg border border-gray-300 px-3 text-sm focus:outline-none focus:ring-2 focus:ring-brand-500"
          />
          <span className="text-gray-400 text-sm">–</span>
          <input
            type="number"
            placeholder="Max ₹"
            defaultValue={searchParams.maxPrice}
            onBlur={(e) => update('maxPrice', e.target.value || undefined)}
            className="w-full h-9 rounded-lg border border-gray-300 px-3 text-sm focus:outline-none focus:ring-2 focus:ring-brand-500"
          />
        </div>
        <div className="flex flex-wrap gap-2 mt-2">
          {[
            ['Under ₹200', undefined, '200'],
            ['₹200–₹500', '200', '500'],
            ['₹500–₹1000', '500', '1000'],
            ['Above ₹1000', '1000', undefined],
          ].map(([label, min, max]) => (
            <button
              key={label}
              onClick={() => {
                update('minPrice', min)
                update('maxPrice', max)
              }}
              className="text-xs border border-gray-200 rounded-full px-3 py-1 hover:bg-brand-50 hover:border-brand-300 hover:text-brand-600"
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {/* In Stock */}
      <div className="flex items-center gap-3">
        <input
          type="checkbox"
          id="in-stock"
          checked={searchParams.inStock === 'true'}
          onChange={(e) => update('inStock', e.target.checked ? 'true' : undefined)}
          className="rounded border-gray-300 text-brand-500 focus:ring-brand-500"
        />
        <label htmlFor="in-stock" className="text-sm font-medium text-gray-700 cursor-pointer">
          In Stock Only
        </label>
      </div>
    </div>
  )
}
