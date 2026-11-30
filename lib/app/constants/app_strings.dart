class AppStrings {
  AppStrings._();

  // App
  static const appTitle = 'Midas';
  static const defaultOrgLabel = 'GSSPL';
  static const emptyValue = '-';
  static const notAvailable = 'N/A';

  // Common actions
  static const login = 'Login';
  static const logout = 'Logout';
  static const cancel = 'Cancel';
  static const save = 'Save';
  static const submit = 'Submit';
  static const remove = 'Remove';
  static const success = 'Success';
  static const ok = 'OK';

  // Common labels
  static const userLabel = 'User :';
  static const assetName = 'Asset Name';
  static const assetCode = 'Asset Code';
  static const serialNo = 'Serial No.';
  static const tagCode = 'Tag code';
  static const locationCode = 'Location Code';
  static const location = 'Location';
  static const scanAssetQr = 'Scan Asset QR';
  static const scanQrOrPressButton = 'Scan QR or Press Button for RFID';
  static const scanQrOrPressButtonOrAssetCode =
      'Scan QR or Press Button for RFID or Asset Code';
  static const scanQrOrPressButtonOrMaterialCode =
      'Scan QR or Press Button for RFID or Material Code';
  static const rfid = 'RFID';
  static const scanLocationQrHere = 'Scan Location QR Here';
  static const assetNameOrCode = 'Asset name or Asset code';
  static const assetSerialNumber = 'Asset Serial Number';
  static const rfidReaderConnected = 'RFID reader connected';
  static const removeAsset = 'Remove asset';

  // System titles
  static const assetTrackingSystem = 'Asset Tracking and Management\nSystem';
  static const equipmentMaintenanceSystem =
      'Equipment Maintenance Management\nSystem';
  static const materialTrackingSystem =
      'Material Tracking and Management\nSystem';

  // Login
  static const userName = 'User Name';
  static const password = 'Password';
  static const poweredBy = 'Powered By';
  static const poweredByUrl = 'https://garimasystem.com/';
  static const loginFailed = 'Login Failed';
  static const authTokenNotReceived = 'Authentication token not received.';
  static const invalidUsernameOrPassword = 'Invalid username or password.';
  static const unableToLogin = 'Unable to login. Please try again.';

  // Domain dialog
  static const noDomains = 'No Domains';
  static const noDomainListReturned = 'No domain list returned from server.';

  // Home
  static const dashboard = 'Dashboard';
  static const frequency = 'Frequency';
  static const rfidFrequencySettings = 'RFID Frequency Settings';
  static const currentFrequency = 'Current Frequency';
  static const selectFrequency = 'Select Frequency';
  static const unableToReadFrequency =
      'Unable to read the current frequency from the RFID device.';
  static const unableToSetFrequency =
      'Unable to set the frequency on the RFID device.';
  static const assetsTab = 'ASSETS';
  static const equipmentsTab = 'EQUIPMENTS';
  static const materialsTab = 'MATERIAL';
  static const noModulesAvailable = 'No modules available for your account.';

  // Menu titles
  static const assignAssetTag = 'Assign Asset Tag';
  static const deAssignAssetTag = 'DeAssign Asset Tag';
  static const assignLocationTag = 'Assign Location Tag';
  static const changeLocationByLocation = 'Change Location By Location';
  static const changeLocationByAsset = 'Change Location By Asset';
  static const changeLocationByMaterial = 'Change Location By Material';
  static const identifyAsset = 'Identify Asset';
  static const searchAsset = 'Search Asset';
  static const auditAssets = 'Audit Assets';
  static const linkEquipmentTag = 'Link Equipment Tag';
  static const delinkEquipmentTag = 'Delink Equipment Tag';
  static const identifyEquipment = 'Identify Equipment';
  static const searchEquipment = 'Search Equipment';
  static const materialAssignTag = 'Material Assign Tag';
  static const materialUnassignTag = 'Material DeAssign Tag';
  static const materialAssignLocationTag = 'Assign Location Tag';
  static const searchMaterial = 'Search Material';
  static const identifyMaterial = 'Identify Material';
  static const materialIssueNote = 'Material Issue Note';

  // Material assign tag
  static const selectSource = 'Select Source';
  static const selectMaterial = 'Select Material';
  static const searchSelectMaterial = 'Search / Select Material';
  static const scanEnterTag = 'Scan / Enter Tag';
  static const scanTagHere = 'Scan Tag Here';
  static const sourceGrn = 'GRN';
  static const sourceInwardQc = 'Inward QC';
  static const sourceJobWork = 'Job Work';
  static const sourceFinishGoods = 'Finish Goods';
  static const sourceOpeningStock = 'Opening Stock';
  static const sourceIntermediate = 'Intermediate';
  static const sourceRequired = 'Source Required';
  static const selectSourceFirst = 'Please select a source first.';
  static const materialRequired = 'Material Required';
  static const selectMaterialFirst = 'Please select a material first.';
  static const startTypingToSearchMaterial = 'Start typing to search materials';
  static const noMaterialsFound = 'No Materials Found';
  static const noMaterialsForSelectedSource =
      'No materials found for the selected source.';
  static const unableToFetchMaterialsRetry =
      'Unable to fetch materials. Please try again.';
  static const materialTagAssignedSuccessfully =
      'Material tag assigned successfully.';
  static const unableToAssignMaterialTag = 'Unable to assign material tag.';
  static const unableToAssignMaterialTagRetry =
      'Unable to assign material tag. Please try again.';
  static const noOfflineMaterialsForSource =
      'No internet connection and no saved materials for this source.';
  static const materialAssignSavedOffline =
      'No internet connection. Tag assignment has been saved locally and will be synchronized automatically.';
  static const materialAssignAlreadyPending =
      'This tag assignment is already saved and waiting to sync.';
  static const syncingInBackground = 'Syncing saved material data...';
  static String materialsSelectedCount(int count) =>
      '$count material${count == 1 ? '' : 's'} selected';
  static const materialNameCodeOrTagCode = 'Material name/code or Tag code';
  static const stopTrackingBeforeChangingMaterial =
      'Please stop tracking before selecting another material.';
  static const unableToStartMaterialTrackingRetry =
      'Unable to start material tracking. Please try again.';
  static const materialTrackingSavedOffline =
      'No internet connection. Scanned tag data has been saved and will be synced automatically.';
  static const materialTrackingSavedForFutureSync =
      'Scanning stopped. Tag data has been saved locally and will be synced when the upload API is available.';
  static const scannedMaterial = 'Scanned Material';

  // Material unassign tag
  static const unassignTag = 'DeAssign Tag';
  static const unassignMaterialTag = 'DeAssign Material Tag';
  static const scanQrHere = 'Scan QR Here';
  static const materialDetails = 'Material Details';
  static const materialNameLabel = 'Material Name';
  static const materialCodeLabel = 'Material Code';
  static const tagCodeLabel = 'Tag Code';
  static const locationLabel = 'Location';
  static const materialDetailsRequired = 'Material Details Required';
  static const fetchDetailsBeforeUnassign =
      'Please fetch material details before unassigning.';
  static const unableToFetchMaterialDetails =
      'Unable to fetch material details.';
  static const unableToFetchMaterialDetailsRetry =
      'Unable to fetch material details. Please try again.';
  static const noTaggedMaterialsFoundForSelection =
      'No tagged materials found for the selected material.';
  static const noOfflineTaggedMaterialsForSelection =
      'No internet connection and no saved tagged materials for this selection.';
  static const materialTagDetailsNotFound =
      'No material details found for this tag.';
  static const selectedMaterialsMissingTagDetails =
      'Selected material(s) are not tagged yet. Assign a material tag first, then assign location.';
  static const noOfflineMaterialDetails =
      'No internet connection and no saved material details for this tag.';
  static const unassignFailed = 'Unassign Failed';
  static const materialTagUnassignedSuccessfully =
      'Material tag unassigned successfully.';
  static const unableToUnassignMaterialTag = 'Unable to unassign material tag.';
  static const unableToUnassignMaterialTagRetry =
      'Unable to unassign material tag. Please try again.';
  static const savedForSync = 'Saved for Sync';
  static const materialUnassignSavedOffline =
      'No internet connection. The unassign request has been saved and will be synced automatically.';
  static const scanMaterialTagQr = 'Scan Material / Tag QR';
  static const scanMaterialTagQrRequired =
      'Please scan or enter a material / tag QR value.';
  static const assignLocationWithMaterial = 'Assign Location with Material';
  static const fetchDetailsBeforeAssignLocation =
      'Please fetch material details before assigning location.';
  static const materialLocationAssignedSuccessfully =
      'Material location assigned successfully.';
  static const unableToAssignMaterialLocation =
      'Unable to assign material location.';
  static const unableToAssignMaterialLocationRetry =
      'Unable to assign material location. Please try again.';
  static const materialLinkLocationSavedOffline =
      'No internet connection. The assign location request has been saved and will be synced automatically.';

  // Logout dialog
  static const logoutConfirmation = 'Are you sure you want to logout?';
  static const logoutFailed = 'Logout Failed';
  static const unableToLogout = 'Unable to logout.';
  static const unableToLogoutRetry = 'Unable to logout. Please try again.';

  // QR scanner
  static const scanQrBarcode = 'Scan QR / Barcode';
  static const unableToStartCamera = 'Unable to start camera.';
  static const alignQrWithinFrame = 'Align the QR / barcode within the frame';

  // Asset search
  static const typeToSearchAssets = 'Type to search assets.';
  static const noAssetsFound = 'No assets found.';

  // Assign asset tag
  static const assignTag = 'Assign Tag';
  static const assignMaterialTag = 'Assign Material Tag';
  static const assignFailed = 'Assign Failed';
  static const tagAssignedSuccessfully = 'Tag assigned successfully.';
  static const unableToAssignTag = 'Unable to assign tag.';
  static const unableToAssignTagRetry =
      'Unable to assign tag. Please try again.';
  static const assetRequired = 'Asset Required';
  static const selectAssetNameOrCode =
      'Please select an asset name or asset code.';

  // DeAssign asset tag
  static const fetchDetails = 'Fetch Details';
  static const fetchFailed = 'Fetch Failed';
  static const unableToFetchAssetDetails = 'Unable to fetch asset details.';
  static const unableToFetchAssetDetailsRetry =
      'Unable to fetch asset details. Please try again.';
  static const assetDetailsRequired = 'Asset Details Required';
  static const fetchDetailsBeforeDeassign =
      'Please fetch asset details before de-assigning.';
  static const deAssignFailed = 'DeAssign Failed';
  static const assetTagDeassignedSuccessfully =
      'Asset tag de-assigned successfully.';
  static const unableToDeassignAssetTag = 'Unable to de-assign asset tag.';
  static const unableToDeassignAssetTagRetry =
      'Unable to de-assign asset tag. Please try again.';

  // Assign location tag
  static const assignLocationWithAsset = 'Assign Location with Asset';
  static const assetQrRequired = 'Asset QR Required';
  static const enterAssetQrRfid =
      'Please scan or enter an asset QR / RFID value.';
  static const duplicateAsset = 'Duplicate Asset';
  static const assetTagAlreadyInList = 'This asset tag is already in the list.';
  static const locationRequired = 'Location Required';
  static const enterLocationQrRfid =
      'Please scan or enter a location QR / RFID value.';
  static const assetsRequired = 'Assets Required';
  static const addAtLeastOneAssetQr = 'Please add at least one asset QR code.';
  static const locationAssignedSuccessfully = 'Location assigned successfully.';
  static const unableToAssignLocation = 'Unable to assign location.';
  static const unableToAssignLocationRetry =
      'Unable to assign location. Please try again.';

  // Change location by location
  static const scanSourceLocation = 'Scan Source Location QR';
  static const scanDestinationLocationQr = 'Scan Destination Location QR';
  static const shift = 'Shift';
  static const transit = 'Transit';
  static const remarks = 'Remarks';
  static const isTaggable = 'Is Taggable';
  static const selectRemarks = 'Select Remarks';
  static const assetNameOrTagCode = 'Asset name or Tag code';
  static const assetsDetails = 'Assets Details :';
  static const change = 'Change';
  static const changeTypeRequired = 'Change Type Required';
  static const selectShiftOrTransit = 'Please select Shift or Transit.';
  static const remarkRequired = 'Remark Required';
  static const selectRemarkFromDropdown = 'Please select a remark.';
  static const selectAtLeastOneAsset = 'Please select at least one asset.';
  static const destinationLocationRequired = 'Destination Location Required';
  static const enterDestinationLocationQrRfid =
      'Please scan or enter a destination location QR / RFID value.';
  static const changeLocationFailed = 'Change Failed';
  static const locationChangedSuccessfully = 'Location changed successfully.';
  static const unableToChangeLocation = 'Unable to change location.';
  static const unableToChangeLocationRetry =
      'Unable to change location. Please try again.';
  static const unableToFetchLocationDetails =
      'Unable to fetch location details.';
  static const unableToFetchLocationDetailsRetry =
      'Unable to fetch location details. Please try again.';
  static const noAssetsAtLocation = 'No assets found at this location.';

  // Change location by asset
  static const scanAssetQrOrPressButton =
      'Scan Asset QR or Press Button for RFID';
  static const currentLocation = 'Current Location';
  static const update = 'Update';
  static const addAssetTagRequired = 'Asset Tag Required';
  static const addAtLeastOneAssetTag = 'Please add at least one asset tag.';
  static const identifyAssetsFailed = 'Identify Assets Failed';
  static const unableToIdentifyAssets = 'Unable to identify assets.';
  static const duplicateAssetTag = 'Duplicate Asset Tag';
  static const assetTagAlreadyAdded = 'This asset tag is already in the list.';
  static const identifiedAssetsRequired = 'Identified Assets Required';
  static const identifyAssetsBeforeUpdate =
      'Please identify assets before updating location.';

  // Change location by material
  static const scanMaterialQr = 'Scan Material QR';
  static const removeMaterial = 'Remove material';
  static const selectedMaterialsRequired = 'Materials Required';
  static const selectMaterialsBeforeUpdate =
      'Please select materials before updating location.';
  static String selectedMaterialsCountLabel(int count) =>
      'Selected Materials: $count';

  // Link equipment tag
  static const equipmentNameOrCode = 'Equipment name or code';
  static const linkTag = 'Link Tag';
  static const startTypingToSearchEquipment =
      'Start typing to search equipment';
  static const noResultsFound = 'No results found';
  static const equipmentRequired = 'Equipment Required';
  static const selectEquipmentFirst = 'Please select equipment first.';
  static const equipmentTagLinkedSuccessfully =
      'Equipment tag linked successfully.';
  static const unableToLinkEquipmentTag = 'Unable to link equipment tag.';
  static const unableToLinkEquipmentTagRetry =
      'Unable to link equipment tag. Please try again.';
  static const unableToFetchEquipmentList =
      'Unable to fetch equipment list. Please try again.';

  // Delink equipment tag
  static const delinkTag = 'Delink Tag';
  static const confirmDelink = 'Confirm Delink';
  static const confirmDelinkEquipmentMessage =
      'Are you sure you want to delink this equipment?';
  static const yes = 'Yes';
  static const no = 'No';
  static const equipmentDetailsRequired = 'Equipment Details Required';
  static const fetchDetailsBeforeDelink =
      'Please fetch equipment details before delinking.';
  static const unableToFetchEquipmentDetails =
      'Unable to fetch equipment details.';
  static const unableToFetchEquipmentDetailsRetry =
      'Unable to fetch equipment details. Please try again.';
  static const equipmentTagDelinkedSuccessfully =
      'Equipment tag delinked successfully.';
  static const unableToDelinkEquipmentTag = 'Unable to delink equipment tag.';
  static const unableToDelinkEquipmentTagRetry =
      'Unable to delink equipment tag. Please try again.';

  // Identify equipment
  static const jobCardNumber = 'Job Card Number';
  static const unableToDownloadJobCardReport =
      'Unable to download job card report.';
  static const storagePermissionRequired =
      'Storage permission is required to download the job card PDF.';

  // Search equipment (find / track)
  static const stopTrackingBeforeChangingEquipment =
      'Please stop the ongoing scan to select another equipment.';
  static const stopTrackingBeforeGoingBack =
      'Please stop the Search Equipment process before going back.';
  static const unableToStartEquipmentTracking =
      'Unable to start equipment tracking. Please try again.';
  static const uploadingDataToServer = 'Uploading data to server...';
  static const noEquipmentTrackingDataScanned =
      'Scanning has been stopped. No data is scanned.';

  // Search asset
  static const assetNameCodeOrTagCode = 'Asset name/code or Tag code';
  static const stopTrackingBeforeChangingAsset =
      'Please stop tracking before selecting another asset.';
  static const unableToStartAssetTracking = 'Unable to start asset tracking.';
  static const unableToStartAssetTrackingRetry =
      'Unable to start asset tracking. Please try again.';
  static const trackingDataSavedSuccessfully =
      'Tracking data saved successfully.';
  static const unableToSaveTrackingData = 'Unable to save tracking data.';
  static const unableToSaveTrackingDataRetry =
      'Unable to save tracking data. Please try again.';
  static const noTrackingDataScanned =
      'Scanning has been stopped. No data was scanned.';
  static const scannedAsset = 'Scanned Asset';
  static const mapAvailableOnMobile = 'Map is available on Android and iOS.';

  // Audit assets
  static const selectAuditName = 'Select Audit Name';
  static const totalAssets = 'Total Assets';
  static const assetsFound = 'Assets Found';
  static const missingAssets = 'Missing Assets';
  static const alienAssets = 'Alien Assets';
  static const invalidTagCount = 'Invalid Tag Count';
  static const validUnassignedTagCount = 'Valid Unassigned Tag Count';
  static const start = 'Start';
  static const stop = 'Stop';
  static const noAuditsFound = 'No audits found.';
  static const scanFailed = 'Scan Failed';
  static const rfidReaderUnavailable =
      'RFID reader is not available. Please connect the device.';
  static const unableToFetchAuditsRetry =
      'Unable to fetch audits. Please try again.';
  static const unableToFetchAuditSummaryRetry =
      'Unable to fetch audit summary. Please try again.';
  static const auditDataSavedSuccessfully = 'Audit data saved successfully.';
  static const unableToSaveAuditData = 'Unable to save audit data.';
  static const unableToSaveAuditDataRetry =
      'Unable to save audit data. Please try again.';

  // Shared validation / snackbars
  static const qrRfidRequired = 'QR / RFID Required';
  static const scanOrEnterQrRfid = 'Please scan or enter a QR / RFID value.';
  static const scanOrEnterQrRfidFirst =
      'Please scan or enter a QR / RFID value first.';

  // Formatted strings
  static String version(String value) =>
      'Version ${value.isEmpty ? notAvailable : value}';

  static String macAddress(String value) => 'Mac Address : $value';

  static String cameraError(String errorCode) =>
      '$unableToStartCamera\n$errorCode';

  // Material issue note
  static const issueNoteNo = 'Issue Note No.';
  static const issueNoteDate = 'Issue Note Date';
  static const indentTypeRequiredLabel = 'Indent Type *';
  static const indentNoRequiredLabel = 'Indent No. *';
  static const selectIndentType = 'Select Indent Type';
  static const selectIndentNo = 'Select Indent No.';
  static const department = 'Department';
  static const enterRemarks = 'Enter Remarks';
  static const materialIssueNoteDetails = 'Material Issue Note Details';
  static const selectIndentToLoadMaterials =
      'Select an indent number to load material details.';
  static const materialLabel = 'Material';
  static const codeLabel = 'Code';
  static const uomLabel = 'UOM';
  static const indentUomLabel = 'Indent UOM';
  static const availableStockLabel = 'Available Stock';
  static const indentQtyLabel = 'Indent Qty';
  static const issuedQtyLabel = 'Issued Qty *';
  static const remainingQtyLabel = 'Remaining Qty';
  static const finalStockLabel = 'Final Stock';
  static const descriptionLabel = 'Description';
  static const enterDescription = 'Enter description';
  static const issueNoteNoRequired = 'Issue Note No. Required';
  static const indentTypeRequired = 'Indent Type Required';
  static const selectIndentTypeFirst = 'Please select an indent type.';
  static const indentNoRequired = 'Indent No. Required';
  static const selectIndentNoFirst = 'Please select an indent number.';
  static const noIndentNosFound = 'No Indent Numbers';
  static const noIndentNosForSelectedType =
      'No indent numbers found for the selected indent type.';
  static const noMaterialsForSelectedIndent =
      'No materials found for the selected indent.';
  static const invalidIssuedQty = 'Invalid Issued Qty';
  static const issuedQtyValidationMessage =
      'Issued quantity cannot be greater than available stock or indent quantity.';
  static const unableToGenerateIssueNoteNo =
      'Unable to generate issue note number. Please try again.';
  static const unableToFetchIndentTypes =
      'Unable to fetch indent types. Please try again.';
  static const unableToFetchIndentNos =
      'Unable to fetch indent numbers. Please try again.';
  static const unableToFetchMaterialIndent =
      'Unable to fetch material indent details. Please try again.';
  static const materialIssueNoteSaved =
      'Material issue note submitted successfully.';
  static const unableToSubmitMaterialIssueNote =
      'Unable to submit material issue note.';
  static const unableToSubmitMaterialIssueNoteRetry =
      'Unable to submit material issue note. Please try again.';

  // Transit form
  static const home = 'Home';
  static const operations = 'Operations';
  static const changeLocation = 'Change Location';
  static const transitForm = 'Transit Form';
  static const selectAsset = 'Select Asset';
  static const changeAsset = 'Change Asset';
  static const selectAssetToContinue = 'Select an asset to continue.';
  static const unableToSearchAssetsRetry =
      'Unable to search assets. Please try again.';
  static const noTransitReport = 'No transit records found.';
  static const unableToLoadTransitReport =
      'Unable to load the transit report. Please try again.';
  static const assetInformation = 'Asset Information';
  static const srNo = 'Sr.No';
  static const withinOrganization = 'Within-Organization';
  static const withinOrganizationGroup = 'Within-OrganizationGroup';
  static const outsideOrganization = 'Outside-Organization';
  static const fromOrganization = 'From Organization';
  static const fromSection = 'From Section';
  static const toSection = 'To Section';
  static const toOrganization = 'To Organization';
  static const contactPerson = 'Contact Person';
  static const contactNumber = 'Contact Number';
  static const purpose = 'Purpose';
  static const isReturnable = 'Is Returnable';
  static const expectedReturnDate = 'Expected Return Date';
  static const outsideOrganizationName = 'Outside Organization Name';
  static const outsideType = 'Outside Type';
  static const contactName = 'Contact Name';
  static const returnToForm = 'Return to Form';
  static const createTransit = 'Create Transit';
  static const selectFromOrganization = '--Select From Organization--';
  static const selectFromSection = '--Select From Section--';
  static const selectToSection = '--Select To Section--';
  static const selectToOrganization = '--Select To Organization--';
  static const selectContactPerson = '--Select Contact Person--';
  static const selectToOrganizationFirst = 'Select To Organization first';
  static const selectFromOrganizationFirst = 'Select From Organization first';
  static const selectOutsideType = '--Select Outside Type--';
  static const selectPurpose = '--Select Purpose--';
  static const enterOutsideOrganizationName = 'Enter Outside Organization Name';
  static const enterContactName = 'Enter Contact Name';
  static const enterContactNumber = 'Enter Contact Number';
  static const customRemark = 'Remark';
  static const enterRemark = 'Enter your remark here...';
  static const datePlaceholder = 'dd-mm-yyyy';
  static const transitType = 'Transit Type';
  static const latestTransit = 'Latest Transit';
  static const updateStatus = 'Update Status';
  static const updateTransitStatus = 'Update Transit Status';
  static const selectStatus = '--Select Status--';
  static const transitReport = 'Transit Stock-In Report';
  static const transitCreatedSuccessfully = 'Transit created successfully.';
  static const unableToCreateTransit = 'Unable to create transit.';
  static const unableToCreateTransitRetry =
      'Unable to create transit. Please try again.';
  static const transitStatusUpdated = 'Transit status updated successfully.';
  static const unableToUpdateTransitStatus =
      'Unable to update transit status. Please try again.';
  static const unableToLoadTransitForm =
      'Unable to load transit form details. Please try again.';
  static const fromOrganizationRequired = 'From Organization is required.';
  static const fromSectionRequired = 'From Section is required.';
  static const toSectionRequired = 'To Section is required.';
  static const toOrganizationRequired = 'To Organization is required.';
  static const contactPersonRequired = 'Contact Person is required.';
  static const outsideOrganizationNameRequired =
      'Outside Organization Name is required.';
  static const outsideTypeRequired = 'Outside Type is required.';
  static const contactNameRequired = 'Contact Name is required.';
  static const purposeRequired = 'Purpose is required.';
  static const customRemarkRequired = 'Remark is required.';
  static const expectedReturnDateRequired =
      'Expected Return Date is required.';
  static const returnDateCannotBePast =
      'Expected return date cannot be in the past.';
  static const invalidContactNumber =
      'Please enter a valid contact number.';
  static const assetsRequiredForTransit =
      'Select at least one asset before creating a transit.';
  static const multipleOrganizationsWarning =
      'Selected assets belong to different organizations. Transit them separately.';
  static const assetMustReturnToOriginalSection =
      'The asset must be returned to its original section.';
  static const transitAccessDenied =
      'You do not have permission to access Transit.';
}
