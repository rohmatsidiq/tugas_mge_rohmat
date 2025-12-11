"use client";

import { useEffect, useState } from "react";
import { Table, Button } from "antd";
import axios from "axios";
import FilterBar from "./FilterBar";

export default function StockBarangTable({ showFilter, setShowFilter }) {
  const [data, setData] = useState([]);
  const [kategoriList, setKategoriList] = useState([]);
  const [filters, setFilters] = useState({});

  const [pagination, setPagination] = useState({
    current: 1,
    pageSize: 10,
    total: 0,
  });

  const fetchKategori = async () => {
    const res = await axios.get("/api/master-kategori");
    const options = res.data.data.map((i) => ({
      label: i.nama_kategori,
      value: i.id,
    }));
    setKategoriList(options);
  };

  const fetchData = async (page = 1, extra = {}) => {
    const params = {
      page,
      limit: 10,
      ...filters,
      ...extra,
    };

    const res = await axios.get("/api/stock-barang", { params });

    setData(res.data.data);
    setPagination({
      ...pagination,
      current: page,
      total: res.data.total,
    });
  };

  useEffect(() => {
    fetchKategori();
    fetchData();
  }, []);

  const columns = [
    {
      title: "Nama Barang",
      dataIndex: "nama_barang",
      sorter: true,
    },
    {
      title: "Kategori",
      dataIndex: "nama_kategori",
      sorter: true,
    },
    {
      title: "Stock",
      dataIndex: "stock_value",
      sorter: true,
    },
    {
      title: "Satuan",
      dataIndex: "satuan",
    },
  ];

  return (
    <>
      {showFilter && (
        <>
          <div className="flex justify-between items-center">
            <p className="font-bold">Filter</p>
            <Button
              type="link"
              onClick={() => setShowFilter(!showFilter)}
              className="text-blue-600"
            >
              Sembunyikan ▲
            </Button>
          </div>

          <FilterBar
            fields={[
              {
                name: "nama_barang",
                label: "Nama Barang",
                placeholder: "Cari nama barang",
              },
              {
                name: "kategori_id",
                label: "Kategori",
                type: "select",
                options: kategoriList,
                placeholder: "Pilih kategori",
              },
            ]}
            onFilter={(f) => {
              setFilters(f);
              fetchData(1, f);
            }}
            kategoriList={kategoriList}
          />
        </>
      )}

      <div className="mt-6 border border-gray-300 rounded-xl overflow-hidden">
        <Table
          rowKey="nama_barang"
          dataSource={data}
          columns={columns}
          pagination={pagination}
          onChange={(pagination, _, sorter) => {
            const sortField = sorter.field || "nama_barang";
            const sortOrder = sorter.order === "ascend" ? "asc" : "desc";

            fetchData(pagination.current, {
              sortBy: sortField,
              order: sortOrder,
            });
          }}
        />
      </div>
    </>
  );
}
