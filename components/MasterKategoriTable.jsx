"use client";

import { useEffect, useState } from "react";
import { Table, Button } from "antd";
import axios from "axios";
import FilterBar from "./FilterBar";

export default function MasterKategoriTable({ showFilter, setShowFilter }) {
  const [data, setData] = useState([]);

  const [filters, setFilters] = useState({});
  const [pagination, setPagination] = useState({
    current: 1,
    pageSize: 10,
    total: 0,
  });

  const fetchData = async (page = 1, extraParams = {}) => {
    const params = {
      page,
      limit: 10,
      ...filters,
      ...extraParams,
    };

    const res = await axios.get("/api/master-kategori", { params });

    setData(res.data.data);
    setPagination({
      ...pagination,
      current: page,
      total: res.data.total,
    });
  };

  useEffect(() => {
    fetchData();
  }, []);

  const columns = [
    {
      title: "Kode Kategori",
      dataIndex: "kode_kategori",
      sorter: true,
    },
    {
      title: "Nama Kategori",
      dataIndex: "nama_kategori",
      sorter: true,
    },
    { title: "Keterangan", dataIndex: "keterangan" },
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
                name: "kode_kategori",
                label: "Kode",
                placeholder: "Kode Kategori",
              },
              {
                name: "nama_kategori",
                label: "Nama Kategori",
                placeholder: "Nama Kategori",
              },
            ]}
            onFilter={(f) => {
              setFilters(f);
              fetchData(1, f);
            }}
          />
        </>
      )}

      <div className="mt-6 border border-gray-300 rounded-xl overflow-hidden">
        <Table
          rowKey="id"
          dataSource={data}
          columns={columns}
          pagination={pagination}
          onChange={(pagination, _, sorter) => {
            const sortField = sorter.field || "id";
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
