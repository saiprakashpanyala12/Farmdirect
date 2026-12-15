export default function ShippingPage() {
  return (
    <div className="container-main py-8">
      <section className="rounded-2xl border border-gray-200 bg-white p-6 shadow-sm sm:p-8">
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.2em] text-primary-600">FarmDirect</p>
        <h1 className="text-3xl font-bold text-gray-900">Shipping and delivery</h1>
        <p className="mt-3 max-w-3xl text-sm leading-6 text-gray-600">Delivery availability, charges, and timing depend on the listing and the seller. Review the delivery address and requested slot when checking out.</p>
        <p className="mt-4 max-w-3xl text-sm leading-6 text-gray-600">Delivery booking is not currently connected. Checkout creates an unpaid test order only; no shipment is scheduled until delivery services are configured.</p>
      </section>
    </div>
  )
}
