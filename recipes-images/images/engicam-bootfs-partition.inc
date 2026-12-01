# Scarthgap-like bootfs/rootfs layout (see ENABLE_PARTITIONS_IMAGE in
# conf/machine/stm32mp25d-icore.conf): the bootfs partition image is built by
# st-image-bootfs, the image provides the rootfs partition only.

# Build the bootfs partition image with the image (flashlayout references it)
do_image[depends] += "st-image-bootfs:do_image_complete"

# /boot is the mount point of the bootfs partition: do not duplicate its
# content in rootfs (in Scarthgap done by image_rootfs_image_clean_task)
engicam_clean_bootfs_from_rootfs() {
    if [ -d ${IMAGE_ROOTFS}/boot ]; then
        find ${IMAGE_ROOTFS}/boot -mindepth 1 -delete
    fi
}
IMAGE_PREPROCESS_COMMAND:append = " engicam_clean_bootfs_from_rootfs"
