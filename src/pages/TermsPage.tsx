export default function TermsPage() {
  return (
    <div className="container-main py-8">
      <section className="rounded-2xl border border-gray-200 bg-white p-6 shadow-sm sm:p-8">
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.2em] text-primary-600">FarmDirect</p>
        <h1 className="text-3xl font-bold text-gray-900">Terms of Use</h1>
        <p className="mt-3 max-w-3xl text-sm leading-6 text-gray-600">FarmDirect helps customers discover produce listings published by farmers. Sellers are responsible for the accuracy of their listings, availability, and product details. Customers should review quantities, prices, and delivery information before placing an order.</p>
        <p className="mt-4 max-w-3xl text-sm leading-6 text-gray-600">The current checkout creates unpaid test orders. Payment processing and delivery booking are not configured, so an order is not confirmation of payment or a scheduled delivery.</p>
      </section>
    </div>
  )
}
