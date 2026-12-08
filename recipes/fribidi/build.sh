PKG_CODE="SSTfbd"
VERSION="1.0.16"
URL="https://github.com/fribidi/fribidi/releases/download/v${VERSION}/fribidi-${VERSION}.tar.xz"
SHA256="1b1cde5b235d40479e91be2f0e88a309e3214c8ab470ec8a2744d82a5a9ea05c"

build_fribidi() {
    banner "Building: fribidi ${VERSION}"
    local staging_destination="${STAGING}/fribidi"
    local source_directory="${WORK}/fribidi-${VERSION}"
    rm -rf "$staging_destination" "${source_directory}"

    download "${URL}" "${SOURCES}/fribidi-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/fribidi-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/fribidi-${VERSION}.tar.xz"

    # Fribidi 1.0.12+ is meson-only (no autotools configure script).
    std_meson_build fribidi "${source_directory}" "$staging_destination" \
        -Ddocs=false \
        -Dtests=false

    # Stage for downstream (pango needs fribidi)
    cp -rP "${staging_destination}${PREFIX}/lib"/libfribidi.so* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/fribidi.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/fribidi"
}
