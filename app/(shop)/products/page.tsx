import type { Metadata } from 'next'
import { createClient } from '@/lib/supabase/server'
import { ProductCard } from '@/components/products/product-card'
import { ProductFilters } from '@/components/products/product-filters'
import { ProductGridSkeleton } from '@/components/ui/skeleton'
import { Suspense } from 'react'
import type { Product } from '@/types'

export const metadata: Metadata = {
  title: 'All Parts',
  description: 'Browse all genuine two-wheeler spare parts — brakes, engine, electrical, tyres and more.',
}

const PER_PAGE = 24

interface PageProps {
  searchParams: {
    category?: string
    brand?: string
    minPrice?: string
    maxPrice?: string
    q?: string
    sort?: string
    page?: string
    inStock?: string
  }
}

export default async function ProductsPage({ searchParams }: PageProps) {
  const supabase = createClient()
  const page = Math.max(1, parseInt(searchParams.page ?? '1', 10))
  const from = (page - 1) * PER_PAGE
  const to = from + PER_PAGE - 1

  // Build query
  let query = supabase
    .from('products')
    .select('*, categories(id, name, slug)', { count: 'exact' })
    .eq('is_active', true)
    .range(from, to)

  if (searchParams.category) {
    // Join via category slug
    const { data: cat } = await supabase
      .from('categories')
      .select('id')
      .eq('slug', searchParams.category)
      .single()
    if (cat) query = query.eq('category_id', cat.id)
  }

  if (searchParams.brand) query = query.eq('brand', searchParams.brand)
  if (searchParams.minPrice) query = query.gte('price', parseFloat(searchParams.minPrice))
  if (searchParams.maxPrice) query = query.lte('price', parseFloat(searchParams.maxPrice))
  if (searchParams.inStock === 'true') query = query.gt('stock_quantity', 0)

  if (searchParams.q) {
    query = query.textSearch('search_vector', searchParams.q, {
      type: 'websearch',
      config: 'english',
    })
  }

  // Sort
  switch (searchParams.sort) {
    case 'price_asc':
      query = query.order('price', { ascending: true })
      break
    case 'price_desc':
      query = query.order('price', { ascending: false })
      break
    case 'rating':
      query = query.order('rating', { ascending: false })
      break
    default:
      query = query.order('created_at', { ascending: false })
  }

  const { data: products, count } = await query
  const totalPages = Math.ceil((count ?? 0) / PER_PAGE)

  // Fetch categories and brands for filters
  const [{ data: categories }, { data: brands }] = await Promise.all([
    supabase.from('categories').select('id, name, slug').order('name'),
    supabase.from('products').select('brand').eq('is_active', true),
  ])
  const uniqueBrands = [...new Set((brands ?? []).map((b) => b.brand))].sort()

  const title = searchParams.q
    ? `Search: "${searchParams.q}"`
    : searchParams.category
    ? `${searchParams.category.replace(/-/g, ' ').replace(/\b\w/g, (c) => c.toUpperCase())} Parts`
    : 'All Parts'

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div className="mb-6">
        <h1 className="text-2xl font-bold text-gray-900 capitalize">{title}</h1>
        <p className="text-sm text-gray-500 mt-1">
          {count ?? 0} product{count !== 1 ? 's' : ''} found
        </p>
      </div>

      <div className="flex flex-col lg:flex-row gap-8">
        {/* Sidebar filters */}
        <aside className="w-full lg:w-64 flex-shrink-0">
          <ProductFilters
            categories={categories ?? []}
            brands={uniqueBrands}
            searchParams={searchParams}
          />
        </aside>

        {/* Grid */}
        <div className="flex-1">
          {/* Sort bar */}
          <div className="flex items-center justify-between mb-4">
            <p className="text-sm text-gray-500">
              Showing {from + 1}–{Math.min(to + 1, count ?? 0)} of {count ?? 0}
            </p>
            <SortSelect current={searchParams.sort} />
          </div>

          <Suspense fallback={<ProductGridSkeleton count={PER_PAGE} />}>
            {products && products.length > 0 ? (
              <>
                <div className="grid grid-cols-2 md:grid-cols-3 xl:grid-cols-4 gap-4">
                  {products.map((p) => (
                    <ProductCard key={p.id} product={p as Product} />
                  ))}
                </div>

                {/* Pagination */}
                {totalPages > 1 && (
                  <Pagination
                    page={page}
                    totalPages={totalPages}
                    searchParams={searchParams}
                  />
                )}
              </>
            ) : (
              <EmptyState query={searchParams.q} />
            )}
          </Suspense>
        </div>
      </div>
    </div>
  )
}

function SortSelect({ current }: { current?: string }) {
  const options = [
    { value: 'newest', label: 'Newest first' },
    { value: 'price_asc', label: 'Price: Low to High' },
    { value: 'price_desc', label: 'Price: High to Low' },
    { value: 'rating', label: 'Top Rated' },
  ]
  return (
    <form>
      <select
        name="sort"
        defaultValue={current ?? 'newest'}
        onChange={(e) => {
          const form = e.target.closest('form') as HTMLFormElement
          form.submit()
        }}
        className="text-sm border border-gray-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-brand-500"
      >
        {options.map((o) => (
          <option key={o.value} value={o.value}>
            {o.label}
          </option>
        ))}
      </select>
    </form>
  )
}

function Pagination({
  page,
  totalPages,
  searchParams,
}: {
  page: number
  totalPages: number
  searchParams: Record<string, string | undefined>
}) {
  const buildHref = (p: number) => {
    const params = new URLSearchParams(
      Object.entries(searchParams).filter(([, v]) => v !== undefined) as [string, string][]
    )
    params.set('page', String(p))
    return `/products?${params.toString()}`
  }

  return (
    <div className="flex items-center justify-center gap-2 mt-10">
      {page > 1 && (
        <a href={buildHref(page - 1)}
          className="px-4 py-2 rounded-lg border border-gray-300 text-sm hover:bg-gray-50">
          Previous
        </a>
      )}
      {Array.from({ length: Math.min(5, totalPages) }, (_, i) => {
        const p = Math.max(1, Math.min(page - 2, totalPages - 4)) + i
        return (
          <a
            key={p}
            href={buildHref(p)}
            className={`px-4 py-2 rounded-lg text-sm ${
              p === page
                ? 'bg-brand-500 text-white'
                : 'border border-gray-300 hover:bg-gray-50'
            }`}
          >
            {p}
          </a>
        )
      })}
      {page < totalPages && (
        <a href={buildHref(page + 1)}
          className="px-4 py-2 rounded-lg border border-gray-300 text-sm hover:bg-gray-50">
          Next
        </a>
      )}
    </div>
  )
}

function EmptyState({ query }: { query?: string }) {
  return (
    <div className="flex flex-col items-center justify-center py-20 text-center">
      <div className="text-5xl mb-4">🔍</div>
      <h3 className="text-lg font-semibold text-gray-900 mb-1">No parts found</h3>
      <p className="text-gray-500 text-sm">
        {query
          ? `No results for "${query}". Try different keywords.`
          : 'Try adjusting your filters.'}
      </p>
    </div>
  )
}
