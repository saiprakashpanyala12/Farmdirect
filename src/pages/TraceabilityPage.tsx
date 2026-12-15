import { Link, useParams } from 'react-router-dom'
import { useProducts } from '@/features/products/useProducts'

export default function TraceabilityPage() {
  const { batchId = '' } = useParams()
  const { products, isLoading, error } = useProducts()
  const product = products.find(item => item.id === batchId)

  return (
    <div className="container-main py-8">
      <p className="text-sm font-semibold uppercase tracking-wide text-primary-600">Product information</p>
      <h1 className="mt-1 text-3xl font-bold text-gray-900">Traceability</h1>
      {error ? <p role="alert" className="mt-5 rounded-xl bg-red-50 p-4 text-sm text-red-700">{error}</p>
        : isLoading ? <p role="status" className="mt-5 text-sm text-gray-500">Loading product information…</p>
          : product ? (
            <section className="mt-6 rounded-2xl border border-gray-200 bg-white p-6">
              <h2 className="text-xl font-semibold text-gray-900">{product.name}</h2>
              <p className="mt-2 text-sm text-gray-600">This listing is associated with {product.farm?.name ?? 'a local farm'} in {product.farm?.district ? `${product.farm.district}, ` : ''}{product.farm?.state ?? 'India'}.</p>
              <p className="mt-3 text-sm text-gray-600">{product.description}</p>
              <p className="mt-4 border-t border-gray-100 pt-4 text-xs leading-5 text-gray-500">This page shows product listing details only. Batch-level origin and certification records are not available for this listing.</p>
              <Link to={`/products/${product.id}`} className="mt-4 inline-flex text-sm font-semibold text-primary-700 hover:underline">View product</Link>
            </section>
          ) : (
            <p className="mt-5 rounded-xl border border-gray-200 bg-white p-5 text-sm text-gray-600">No product listing matches reference <span className="font-medium">{batchId}</span>. Batch-level traceability records are not configured.</p>
          )}
    </div>
  )
}
