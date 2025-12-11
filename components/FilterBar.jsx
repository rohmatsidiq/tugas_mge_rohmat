"use client";

import { Button, Input, Select, Form } from "antd";

export default function FilterBar({ fields, kategoriList = [], onFilter }) {
  const [form] = Form.useForm();

  const submit = () => {
    const values = form.getFieldsValue();
    onFilter(values);
  };

  const resetFilter = () => {
    form.resetFields();
    onFilter({});
  };

  return (
    <div className="mb-4 mt-4 filter-bar">
      <Form
        labelWrap
        labelCol={{ flex: "115px" }}
        labelAlign="left"
        wrapperCol={{ flex: 1 }}
        colon={false}
        form={form}
      >
        <div className="grid grid-cols-2 gap-4">
          {fields.map((field) => (
            <Form.Item key={field.name} name={field.name} label={field.label}>
              {field.type === "select" ? (
                <Select
                  allowClear
                  placeholder={`Pilih ${field.label}`}
                  options={kategoriList}
                />
              ) : (
                <Input allowClear placeholder={`Cari ${field.label}`} />
              )}
            </Form.Item>
          ))}
        </div>

        <div className="flex justify-end gap-2">
          <Button
            type="primary"
            danger
            shape="round"
            className="mt-3"
            onClick={resetFilter}
          >
            Reset
          </Button>

          <Button
            type="primary"
            onClick={submit}
            shape="round"
            className="mt-3"
          >
            Terapkan
          </Button>
        </div>
      </Form>
    </div>
  );
}
