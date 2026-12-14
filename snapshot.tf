//
// Create a new Compute Snapshot Schedule with retention period.
//
resource "yandex_compute_snapshot_schedule" "vm1_snapsched" {
  #name = "vm1-${var.flow}-snapshedule"
  schedule_policy {
    expression = "0 0 * * *"
  }

  retention_period = "168h"

  snapshot_spec {
    description = "rvm1-snapshot"
  }

  disk_ids = [yandex_compute_instance.web1.boot_disk.0.disk_id, yandex_compute_instance.zabser.boot_disk.0.disk_id, yandex_compute_instance.elastic.boot_disk.0.disk_id]
}

resource "yandex_compute_snapshot_schedule" "vm2_snapsched" {
  #name = "vm2-${var.flow}-snapshedule"
  schedule_policy {
    expression = "0 1 * * *"
  }

  retention_period = "168h"

  snapshot_spec {
    description = "vmrest-snapshot"
  }

  disk_ids = [yandex_compute_instance.web2.boot_disk.0.disk_id,yandex_compute_instance.bastion.boot_disk.0.disk_id,yandex_compute_instance.ikibana.boot_disk.0.disk_id]
}