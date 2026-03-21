'use client'

import { useRouter, useSearchParams } from 'next/navigation'

interface SortSelectProps {
  current?: string
}

export function SortSelect({ current }: SortSelectProps) {
  const router = useRouter()
  const searchParams = useSearchParams()

  const options = [
    { value: 'newest', label: 'Newest first' },
    { value: 'price_asc', label: 'Price: Low to High' },
    { value: 'price_desc', label: 'Price: High to Low' },
    { value: 'rating', label: 'Top Rated' },
  ]

  const handleSortChange = (value: string) => {
    const params = new URLSearchParams(searchParams.toString())
    params.set('sort', value)
    params.delete('page') // reset to first page
    router.push(`/products?${params.toString()}`)
  }

  return (
    <select
      value={current ?? 'newest'}
      onChange={(e) => handleSortChange(e.target.value)}
      className="text-sm border border-gray-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-brand-500"
    >
      {options.map((o) => (
        <option key={o.value} value={o.value}>
          {o.label}
        </option>
      ))}
    </select>
  )
}