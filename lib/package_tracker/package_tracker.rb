module PackageTracker; end

require_relative "package_tracker/package"
require_relative "package_tracker/packages/standard_package"
require_relative "package_tracker/packages/express_package"
require_relative "package_tracker/packages/overnight_package"
require_relative "package_tracker/shipment"
require_relative "package_tracker/tracking_event"
require_relative "package_tracker/events/picked_up"
require_relative "package_tracker/events/in_transit"
require_relative "package_tracker/events/out_for_delivery"
require_relative "package_tracker/events/delivered"
require_relative "package_tracker/notifier"
require_relative "package_tracker/notifiers/email_notifier"
require_relative "package_tracker/repositories/in_memory"
require_relative "package_tracker/tracking_service"
# main package tracker file that requires all necessary files