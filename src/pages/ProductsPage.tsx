import { useMemo, useState } from 'react'
import { Link } from 'react-router-dom'
import EmptyState from '@/components/ui/EmptyState'
import ProductCard from '@/features/products/ProductCard'
import { useProducts } from '@/features/products/useProducts'

export default function ProductsPage() {
  const { products, isLoading, error } = useProducts()
  const [query, setQuery] = useState('')
  const filteredProducts = useMemo(() => {
    const normalizedQuery = query.trim().toLowerCase()
    if (!normalizedQuery) return products
    return products.filter(product =>
      [product.name, product.description, product.category?.name, product.farm?.name]
        .some(value => value?.toLowerCase().includes(normalizedQuery))
    )
  }, [products, query])

  return (
    <div className="container-main py-8">
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <p className="text-sm font-semibold uppercase tracking-wide text-primary-600">FarmDirect marketplace</p>
          <h1 className="mt-1 text-3xl font-bold text-gray-900">Fresh from local farms</h1>
        </div>
        <label className="w-full text-sm font-medium sm:max-w-sm">
          Search products
          <input
            className="input mt-1"
            type="search"
            value={query}
            onChange={event => setQuery(event.target.value)}
            placeholder="Try tomatoes or vegetables"
          />
        </label>
      </header>
      {error ? <p role="alert" className="mt-5 rounded-xl bg-red-50 p-4 text-sm text-red-700">{error}</p>
        : isLoading ? <p role="status" className="mt-5 text-sm text-gray-500">Loading products…</p>
          : filteredProducts.length === 0 ? (
            <EmptyState
              title={query ? 'No matching products' : 'No products available yet'}
              description={query ? 'Try another product, farm, or category name.' : 'Check back soon for fresh listings from local farmers.'}
              action={query ? <button type="button" className="btn-secondary" onClick={() => setQuery('')}>Clear search</button> : undefined}
              className="mt-6 rounded-2xl border border-dashed border-gray-300 bg-white"
            />
          ) : (
            <>
              <p className="mt-5 text-sm text-gray-500">{filteredProducts.length} {filteredProducts.length === 1 ? 'product' : 'products'}</p>
              <div className="mt-4 grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-4">
                {filteredProducts.map(product => <ProductCard key={product.id} product={product} />)}
              </div>
            </>
          )}
      <p className="mt-8 text-sm text-gray-500">Looking for a particular crop? <Link to="/harvest-calendar" className="font-semibold text-primary-700 hover:underline">View upcoming harvests</Link>.</p>
    </div>
  )
}
