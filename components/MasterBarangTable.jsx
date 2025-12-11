"use client";

import { useEffect, useState } from "react";
import { Table, Button } from "antd";
import axios from "axios";
import FilterBar from "./FilterBar";
import { FaCircleCheck } from "react-icons/fa6";
import { RxCross2 } from "react-icons/rx";
import dayjs from "dayjs";

export default function MasterBarangTable({ showFilter, setShowFilter }) {
  const [data, setData] = useState([]);
  const [kategoriList, setKategoriList] = useState([]);

  const [pagination, setPagination] = useState({
    current: 1,
    pageSize: 10,
    total: 0,
  });

  const [filters, setFilters] = useState({});
  const [sorting, setSorting] = useState({
    sortBy: "mb.id",
    order: "asc",
  });

  const fetchKategori = async () => {
    const res = await axios.get("/api/master-kategori");
    const options = res.data.data.map((i) => ({
      label: i.nama_kategori,
      value: i.id,
    }));
    setKategoriList(options);
  };

  const fetchData = async (page = 1, extraParams = {}) => {
    const params = {
      page,
      limit: 10,
      ...filters,
      ...sorting,
      ...extraParams,
    };

    const res = await axios.get("/api/master-barang", { params });

    setData(res.data.data);
    setPagination((prev) => ({
      ...prev,
      current: page,
      total: res.data.total,
    }));
  };

  useEffect(() => {
    fetchKategori();
    fetchData();
  }, []);

  useEffect(() => {
    fetchData(pagination.current);
  }, [filters, sorting, pagination.current]);

  const columns = [
    {
      title: "Kode Barang",
      dataIndex: "kode_barang",
      sorter: true,
      sortField: "mb.kode_barang",
    },
    {
      title: "Nama Barang",
      dataIndex: "nama_barang",
      sorter: true,
      sortField: "mb.nama_barang",
    },
    {
      title: "Tanggal Pembuatan",
      dataIndex: "tanggal_pembuatan",
      sorter: true,
      sortField: "mb.tanggal_pembuatan",
      render: (value) => (value ? dayjs(value).format("DD/MM/YYYY") : "-"),
    },

    {
      title: "Kategori",
      dataIndex: "nama_kategori",
      sorter: true,
      sortField: "mk.nama_kategori",
    },
    {
      title: "Satuan",
      dataIndex: "satuan",
      sorter: true,
      sortField: "mb.satuan",
    },
    {
      title: "Ada Stock",
      dataIndex: "ada_stock",
      sorter: true,
      sortField: "mb.ada_stock",
      render: (v) =>
        v ? (
          <FaCircleCheck className="text-green-600 text-xl" />
        ) : (
          <RxCross2 className="text-red-600 text-xl" />
        ),
    },

    {
      title: "Keterangan",
      dataIndex: "keterangan",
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
              { name: "kode_barang", label: "Kode Barang" },
              { name: "nama_barang", label: "Nama Barang" },
              { name: "kategori_id", label: "Kategori", type: "select" },
              { name: "satuan", label: "Satuan" },
              { name: "keterangan", label: "Keterangan" },
            ]}
            kategoriList={kategoriList}
            onFilter={(values) => {
              setFilters(values);
              setPagination((prev) => ({ ...prev, current: 1 }));
            }}
          />
        </>
      )}

      <div className="mt-6 border border-gray-300 rounded-xl overflow-hidden">
        <Table
          columns={columns}
          dataSource={data}
          pagination={pagination}
          rowKey="id"
          onChange={(p, f, sorter) => {
            const col = columns.find((c) => c.dataIndex === sorter.field);

            const sortField = col?.sortField ?? "mb.id";
            const sortOrder =
              sorter.order === "ascend"
                ? "asc"
                : sorter.order === "descend"
                ? "desc"
                : sorting.order;

            setSorting({
              sortBy: sortField,
              order: sortOrder,
            });

            setPagination((prev) => ({
              ...prev,
              current: p.current,
            }));
          }}
        />
      </div>
    </>
  );
}
