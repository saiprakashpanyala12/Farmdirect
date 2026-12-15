import ProductCard from '@/features/products/ProductCard'
import { useProducts } from '@/features/products/useProducts'
import EmptyState from '@/components/ui/EmptyState'

export default function SurplusPage() {
  const { products, isLoading, error } = useProducts()
  const surplusProducts = products.filter(product => product.is_surplus && product.is_active && !product.is_archived)

  return (
    <div className="container-main py-8">
      <p className="text-sm font-semibold uppercase tracking-wide text-primary-600">Reduce food waste</p>
      <h1 className="mt-1 text-3xl font-bold text-gray-900">Surplus produce</h1>
      <p className="mt-3 max-w-2xl text-sm leading-6 text-gray-600">Browse active surplus listings offered by farmers. Availability and prices can change as stock is sold.</p>
      {error ? <p role="alert" className="mt-5 rounded-xl bg-red-50 p-4 text-sm text-red-700">{error}</p>
        : isLoading ? <p role="status" className="mt-5 text-sm text-gray-500">Loading surplus listings…</p>
          : surplusProducts.length === 0 ? (
            <EmptyState
              title="No surplus listings right now"
              description="Check back later to find produce offered at surplus prices."
              className="mt-6 rounded-2xl border border-dashed border-gray-300 bg-white"
            />
          ) : (
            <div className="mt-6 grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-4">
              {surplusProducts.map(product => <ProductCard key={product.id} product={product} />)}
            </div>
          )}
    </div>
  )
}
