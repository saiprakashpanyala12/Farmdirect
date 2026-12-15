import { useState, type ImgHTMLAttributes } from 'react'

const FALLBACK_IMAGE = `data:image/svg+xml,${encodeURIComponent(
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 480"><rect width="640" height="480" fill="#f0fdf4"/><path d="M0 360c110-65 210-40 320 5s210 35 320-20v135H0z" fill="#dcfce7"/><path d="M320 310V190m0 60c-55-8-86-41-91-87 55 0 86 31 91 87zm0-35c8-55 40-84 87-89-1 54-32 84-87 89z" fill="none" stroke="#15803d" stroke-linecap="round" stroke-linejoin="round" stroke-width="14"/><text x="320" y="420" fill="#166534" font-family="Arial,sans-serif" font-size="24" text-anchor="middle">FarmDirect produce</text></svg>'
)}`

type Props = Omit<ImgHTMLAttributes<HTMLImageElement>, 'src'> & {
  src?: string | null
}

export default function ProductImage({ src, alt, ...props }: Props) {
  const [failedSource, setFailedSource] = useState<string | null>(null)
  const hasFailed = !!src && failedSource === src

  return (
    <img
      {...props}
      src={!src || hasFailed ? FALLBACK_IMAGE : src}
      alt={alt}
      onError={() => setFailedSource(src ?? null)}
    />
  )
}
