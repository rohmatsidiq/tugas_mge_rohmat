import { db } from "@/lib/db";

export async function GET(req) {
  const { searchParams } = new URL(req.url);

  const page = parseInt(searchParams.get("page") || 1);
  const limit = parseInt(searchParams.get("limit") || 10);
  const offset = (page - 1) * limit;

  const sortBy = searchParams.get("sortBy") || "mb.id";
  const order = searchParams.get("order") || "asc";

  const kode = searchParams.get("kode_barang") || "";
  const nama = searchParams.get("nama_barang") || "";
  const kategori = searchParams.get("kategori_id") || "";
  const satuan = searchParams.get("satuan") || "";
  const keterangan = searchParams.get("keterangan") || "";
  const adaStock = searchParams.get("ada_stock");

  let filter = `WHERE mb.kode_barang LIKE ? AND mb.nama_barang LIKE ? AND mb.satuan LIKE ? AND mb.keterangan LIKE ?`;
  const params = [`%${kode}%`, `%${nama}%`, `%${satuan}%`, `%${keterangan}%`];

  if (kategori) {
    filter += ` AND mb.kategori_id = ?`;
    params.push(kategori);
  }

  if (adaStock !== null && adaStock !== undefined) {
    filter += ` AND mb.ada_stock = ?`;
    params.push(adaStock);
  }

  try {
    const [rows] = await db.query(
      `
      SELECT 
        mb.*,
        mk.nama_kategori
      FROM master_barang mb
      LEFT JOIN master_kategori mk ON mb.kategori_id = mk.id
      ${filter}
      ORDER BY ${sortBy} ${order}
      LIMIT ? OFFSET ?
      `,
      [...params, limit, offset]
    );

    const [count] = await db.query(
      `SELECT COUNT(*) as total FROM master_barang mb ${filter}`,
      params
    );

    return Response.json({
      data: rows,
      page,
      total: count[0].total,
    });
  } catch (err) {
    return Response.json({ error: err.message }, { status: 500 });
  }
}
