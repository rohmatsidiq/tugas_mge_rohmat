"use client";

import { Button, Radio } from "antd";
import { useState } from "react";
import MasterBarangTable from "@/components/MasterBarangTable";
import MasterKategoriTable from "@/components/MasterKategoriTable";
import StockBarangTable from "@/components/StockBarangTable";
import { FiHome } from "react-icons/fi";
import { IoLogOutOutline } from "react-icons/io5";

export default function Page() {
  const [tab, setTab] = useState("1");
  const [showFilter, setShowFilter] = useState(false);

  const renderContent = () => {
    switch (tab) {
      case "1":
        return (
          <MasterBarangTable
            showFilter={showFilter}
            setShowFilter={setShowFilter}
          />
        );
      case "2":
        return (
          <MasterKategoriTable
            showFilter={showFilter}
            setShowFilter={setShowFilter}
          />
        );
      case "3":
        return (
          <StockBarangTable
            showFilter={showFilter}
            setShowFilter={setShowFilter}
          />
        );
      default:
        return null;
    }
  };

  return (
    <>
      <div className="bg-[#0064FF] text-white p-4 flex justify-end items-center">
        <div className="flex items-center justify-end text-white">
          <Button
            style={{ color: "white" }}
            type="link"
            className="button-link text-white"
            icon={<FiHome className="text-xl" />}
          >
            Home
          </Button>
          <Button
            style={{ color: "white" }}
            type="link"
            className="button-link text-white"
            icon={<IoLogOutOutline className="text-2xl" />}
          >
            Logout
          </Button>
        </div>
      </div>

      <div className="p-6">
        <h1 className="text-2xl font-semibold mb-4">Master Data</h1>

        <div className="flex justify-center">
          <Radio.Group
            value={tab}
            onChange={(e) => {
              setTab(e.target.value);
              setShowFilter(false);
            }}
            buttonStyle="solid"
            className="mb-4"
          >
            <Radio.Button value="1">Master Barang</Radio.Button>
            <Radio.Button value="2">Master Kategori Barang</Radio.Button>
            <Radio.Button value="3">Stock Barang</Radio.Button>
          </Radio.Group>
        </div>

        <div className="flex justify-end">
          <Button
            onClick={() => setShowFilter(!showFilter)}
            color="orange"
            variant="outlined"
            shape="round"
          >
            Filter
          </Button>
        </div>

        <div className="mt-4">{renderContent()}</div>
      </div>
    </>
  );
}
