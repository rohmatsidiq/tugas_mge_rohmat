import { db } from "@/lib/db";

export async function GET(req) {
  const { searchParams } = new URL(req.url);

  const page = parseInt(searchParams.get("page") || 1);
  const limit = parseInt(searchParams.get("limit") || 10);
  const offset = (page - 1) * limit;

  const sortBy = searchParams.get("sortBy") || "id";
  const order = searchParams.get("order") || "asc";

  const kode = searchParams.get("kode_kategori") || "";
  const nama = searchParams.get("nama_kategori") || "";

  try {
    const [rows] = await db.query(
      `
      SELECT * FROM master_kategori
      WHERE kode_kategori LIKE ? AND nama_kategori LIKE ?
      ORDER BY ${sortBy} ${order}
      LIMIT ? OFFSET ?
      `,
      [`%${kode}%`, `%${nama}%`, limit, offset]
    );

    const [count] = await db.query(
      `SELECT COUNT(*) as total FROM master_kategori
       WHERE kode_kategori LIKE ? AND nama_kategori LIKE ?`,
      [`%${kode}%`, `%${nama}%`]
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
