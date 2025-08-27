export default function SettingsPage() {
  return (
    <div className="container mx-auto p-6">
      <div className="space-y-6">
        <div>
          <h2 className="text-3xl font-bold tracking-tight">Settings</h2>
          <p className="text-muted-foreground">
            Manage sites, users, and system configuration
          </p>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">Site Management</h3>
          <div className="flex h-[200px] items-center justify-center text-muted-foreground">
            Site management interface will be implemented in Stage 5
          </div>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">User Management</h3>
          <div className="flex h-[200px] items-center justify-center text-muted-foreground">
            User management interface will be implemented in Stage 5
          </div>
        </div>

        <div className="rounded-lg border bg-card p-6">
          <h3 className="mb-4 text-lg font-semibold">Tariff Settings</h3>
          <div className="flex h-[200px] items-center justify-center text-muted-foreground">
            Tariff management interface will be implemented in Stage 5
          </div>
        </div>
      </div>
    </div>
  );
}
