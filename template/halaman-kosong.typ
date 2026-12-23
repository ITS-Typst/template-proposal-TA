// ============================================================
// AUTO — Ganti halaman dan halaman kosong (cetak bolak-balik)
//
// print-ready: true  → tiap bagian mulai di halaman ganjil; halaman
//                      genap yang dilewati diberi keterangan kosong.
// print-ready: false → ganti halaman biasa, tanpa halaman kosong.
// Nilai print-ready diatur di data.yaml.
// ============================================================

#let print-ready = yaml("../data.yaml").at("print-ready", default: true)

// Jarak tepi. print-ready: margin cermin (sisi jilid selalu di dalam).
#let page-margin = if print-ready {
  (inside: 3cm, outside: 2cm, top: 3cm, bottom: 2.5cm)
} else {
  (left: 3cm, right: 2cm, top: 3cm, bottom: 2.5cm)
}

// Pindah ke bagian berikutnya. Penanda di kedua sisi pagebreak dipakai
// `filler-foreground` untuk mengenali halaman kosong yang disisipkan.
// `trailing: false` dipakai di akhir dokumen.
#let halaman-kosong(lang: "id", trailing: true) = {
  if not print-ready {
    if trailing { pagebreak(weak: true) }
  } else if trailing {
    [#metadata(lang)<odd-break-start>]
    pagebreak(weak: true, to: "odd")
    [#metadata(none)<odd-break-end>]
  } else {
    // Akhir dokumen: tambahkan halaman belakang lembar terakhir bila perlu.
    // Posisi dibaca dari penanda, bukan here(), agar layout konvergen.
    [#box()#metadata(none)<doc-end>]
    context if calc.odd(query(<doc-end>).first().location().page()) {
      pagebreak()
      [#metadata(lang)<last-blank>]
    }
  }
}

// Menulis keterangan pada halaman kosong: pagebreak dimulai di halaman
// sebelumnya (atau di puncak halaman ini) dan berakhir di halaman sesudahnya.
#let filler-foreground = context {
  if not print-ready { return }
  let p = here().page()
  let starts = query(<odd-break-start>)
  let ends = query(<odd-break-end>)
  let lang = none
  for i in range(calc.min(starts.len(), ends.len())) {
    let start = starts.at(i).location()
    let end = ends.at(i).location()
    let at-top = start.position().y <= 3cm + 1pt
    if end.page() == p + 1 and (start.page() == p - 1 or (start.page() == p and at-top)) {
      lang = starts.at(i).value
      break
    }
  }
  let last = query(<last-blank>).find(m => m.location().page() == p)
  if last != none { lang = last.value }
  if lang == none { return }
  // Halaman kosong selalu halaman genap: tepi luar di kiri, jilid di kanan.
  place(top + center, dx: -0.5cm, dy: 3cm, emph(
    if lang == "id" { "Halaman ini sengaja dikosongkan." }
    else { "This page is intentionally left blank." },
  ))
}
