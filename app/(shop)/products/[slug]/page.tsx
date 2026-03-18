import { notFound } from 'next/navigation'
import type { Metadata } from 'next'
import { createClient } from '@/lib/supabase/server'
import { ProductDetailClient } from '@/components/products/product-detail-client'
import { ProductCard } from '@/components/products/product-card'
import type { Product } from '@/types'

interface PageProps {
  params: { slug: string }
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const supabase = createClient()
  const { data: product } = await supabase
    .from('products')
    .select('name, description, images')
    .eq('slug', params.slug)
    .single()

  if (!product) return { title: 'Product Not Found' }

  return {
    title: product.name,
    description: product.description?.slice(0, 160),
    openGraph: {
      title: product.name,
      description: product.description?.slice(0, 160),
      images: product.images?.[0] ? [{ url: product.images[0] }] : [],
    },
  }
}

export default async function ProductDetailPage({ params }: PageProps) {
  const supabase = createClient()

  const { data: product } = await supabase
    .from('products')
    .select('*, categories(id, name, slug)')
    .eq('slug', params.slug)
    .eq('is_active', true)
    .single()

  if (!product) notFound()

  // Reviews
  const { data: reviews } = await supabase
    .from('reviews')
    .select('*, profiles(name)')
    .eq('product_id', product.id)
    .order('created_at', { ascending: false })
    .limit(10)

  // Related products (same category)
  const { data: related } = await supabase
    .from('products')
    .select('*, categories(id, name, slug)')
    .eq('category_id', product.category_id)
    .eq('is_active', true)
    .neq('id', product.id)
    .limit(4)

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <ProductDetailClient
        product={product as Product}
        reviews={reviews ?? []}
      />

      {/* Related Products */}
      {related && related.length > 0 && (
        <section className="mt-16 pt-10 border-t border-gray-200">
          <h2 className="text-xl font-bold text-gray-900 mb-6">
            Related Products
          </h2>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
            {related.map((p) => (
              <ProductCard key={p.id} product={p as Product} />
            ))}
          </div>
        </section>
      )}
    </div>
  )
}
