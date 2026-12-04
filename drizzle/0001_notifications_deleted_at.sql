CREATE TABLE "licenses" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"license_key" text NOT NULL,
	"plan_type" text DEFAULT 'mensuel' NOT NULL,
	"organization_id" uuid,
	"max_users" integer DEFAULT 3 NOT NULL,
	"is_active" boolean DEFAULT true NOT NULL,
	"activated_at" timestamp,
	"expires_at" timestamp,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "licenses_license_key_unique" UNIQUE("license_key")
);
--> statement-breakpoint
ALTER TABLE "notifications" ADD COLUMN "deleted_at" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "licenses" ADD CONSTRAINT "licenses_organization_id_organizations_id_fk" FOREIGN KEY ("organization_id") REFERENCES "public"."organizations"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "audit_org_created" ON "audit_logs" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "cat_org_archived" ON "categories" USING btree ("organization_id","archived");--> statement-breakpoint
CREATE INDEX "cust_org_type" ON "customers" USING btree ("organization_id","type","archived");--> statement-breakpoint
CREATE INDEX "exp_org_supplier" ON "expenses" USING btree ("organization_id","supplier_id");--> statement-breakpoint
CREATE INDEX "ii_org_invoice" ON "invoice_items" USING btree ("organization_id","invoice_id");--> statement-breakpoint
CREATE INDEX "inv_org_created" ON "invoices" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "inv_org_status_created" ON "invoices" USING btree ("organization_id","status","created_at");--> statement-breakpoint
CREATE INDEX "inv_org_customer" ON "invoices" USING btree ("organization_id","customer_id");--> statement-breakpoint
CREATE INDEX "notif_org_created" ON "notifications" USING btree ("organization_id","created_at");--> statement-breakpoint
CREATE INDEX "pay_org_invoice_sale" ON "payments" USING btree ("organization_id","invoice_id","sale_id");--> statement-breakpoint
CREATE INDEX "pay_org_customer" ON "payments" USING btree ("organization_id","customer_id");--> statement-breakpoint
CREATE INDEX "prod_org_active" ON "products" USING btree ("organization_id","active","quantity");--> statement-breakpoint
CREATE INDEX "poi_org_order" ON "purchase_order_items" USING btree ("organization_id","purchase_order_id");--> statement-breakpoint
CREATE INDEX "po_org_status" ON "purchase_orders" USING btree ("organization_id","status","created_at");--> statement-breakpoint
CREATE INDEX "qi_org_quote" ON "quote_items" USING btree ("organization_id","quote_id");--> statement-breakpoint
CREATE INDEX "quote_org_status" ON "quotes" USING btree ("organization_id","status","created_at");--> statement-breakpoint
CREATE INDEX "si_sale_product" ON "sale_items" USING btree ("sale_id","product_id");--> statement-breakpoint
CREATE INDEX "sale_org_status_created" ON "sales" USING btree ("organization_id","status","created_at");--> statement-breakpoint
CREATE INDEX "sale_org_customer" ON "sales" USING btree ("organization_id","customer_id");--> statement-breakpoint
CREATE INDEX "soi_org_order" ON "service_order_items" USING btree ("organization_id","order_id");--> statement-breakpoint
CREATE INDEX "so_org_assignee" ON "service_orders" USING btree ("organization_id","assignee_id","status");--> statement-breakpoint
CREATE INDEX "so_org_due" ON "service_orders" USING btree ("organization_id","due_date");--> statement-breakpoint
CREATE INDEX "svc_org_active" ON "services" USING btree ("organization_id","active");--> statement-breakpoint
CREATE INDEX "loc_org_default" ON "stock_locations" USING btree ("organization_id","is_default");--> statement-breakpoint
CREATE INDEX "sm_prod_loc" ON "stock_movements" USING btree ("product_id","location_id");--> statement-breakpoint
CREATE INDEX "sup_org_archived" ON "suppliers" USING btree ("organization_id","archived");