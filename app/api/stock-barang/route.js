import { db } from "@/lib/db";

export async function GET(req) {
  const { searchParams } = new URL(req.url);

  const page = parseInt(searchParams.get("page") || 1);
  const limit = parseInt(searchParams.get("limit") || 10);
  const offset = (page - 1) * limit;

  const sortBy = searchParams.get("sortBy") || "nama_barang";
  const order = searchParams.get("order") || "asc";

  const nama = searchParams.get("nama_barang") || "";
  const kategori = searchParams.get("kategori_id") || "";

  let filter = `
    WHERE 
      mb.ada_stock = 1
      AND sb.stock > 0
      AND mb.nama_barang LIKE ?
  `;
  const params = [`%${nama}%`];

  if (kategori) {
    filter += ` AND mb.kategori_id = ?`;
    params.push(kategori);
  }

  try {
    const [rows] = await db.query(
      `
      SELECT 
        mb.nama_barang,
        mk.nama_kategori,
        mb.satuan,
        sb.stock as stock_value
      FROM master_barang mb
      LEFT JOIN master_kategori mk ON mb.kategori_id = mk.id
      LEFT JOIN stock_barang sb ON sb.barang_id = mb.id
      ${filter}
      ORDER BY ${sortBy} ${order}
      LIMIT ? OFFSET ?
      `,
      [...params, limit, offset]
    );

    const [count] = await db.query(
      `
      SELECT COUNT(*) AS total
      FROM master_barang mb
      LEFT JOIN stock_barang sb ON sb.barang_id = mb.id
      ${filter}
      `,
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
