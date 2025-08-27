export default function ReportingPage() {
  return (
    <div className="container mx-auto p-6">
      <div className="space-y-6">
        <div>
          <h2 className="text-3xl font-bold tracking-tight">Reporting</h2>
          <p className="text-muted-foreground">
            Generate and export detailed energy consumption reports
          </p>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">CSV Export</h3>
          <div className="flex h-[300px] items-center justify-center text-muted-foreground">
            CSV export functionality will be implemented in Stage 4
          </div>
        </div>
      </div>
    </div>
  );
}
