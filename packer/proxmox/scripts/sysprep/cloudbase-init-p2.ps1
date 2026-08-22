while (!(Select-String -Path 'C:\setup\cloud-init.log' -Pattern 'Installation completed successfully' -Quiet)) {
    echo "Wait cloud-init installation end..."
    Start-Sleep 5
}

echo "Show cloudinit service"
Get-Service -Name cloudbase-init

echo "Move config files to location"
# Move conf files to Cloudbase directory
copy-item "G:\sysprep\cloudbase-init.conf" "C:\Program Files\Cloudbase Solutions\Cloudbase-Init\conf\cloudbase-init.conf" -force
copy-item "G:\sysprep\cloudbase-init-unattend.conf" "C:\Program Files\Cloudbase Solutions\Cloudbase-Init\conf\cloudbase-init-unattend.conf" -force
copy-item "G:\sysprep\cloudbase-init-unattend.xml" "C:\Program Files\Cloudbase Solutions\Cloudbase-Init\conf\cloudbase-init-unattend.xml" -force

echo "Disable cloudbaseinit at start"
# disable cloudbase-init start
Set-Service -Name cloudbase-init -StartupType Disabled

# Run sysprep
# /quit makes sysprep generalize, exit, and leave Windows running. Without an explicit
# option sysprep tears the machine down while packer's provisioner is still connected,
# so the build dies at the last step with:
#   Error uploading script: ... dial tcp <ip>:5986: connect: no route to host
#   ==> Builds finished but no artifacts were created.
# With /quit the provisioner returns cleanly and packer stops the VM and converts it to
# a template itself -- same end state, without losing the WinRM connection.
cd "C:\Program Files\Cloudbase Solutions\Cloudbase-Init\conf\"
start-process -FilePath "C:/Windows/system32/sysprep/sysprep.exe" -ArgumentList "/generalize /oobe /mode:vm /unattend:cloudbase-init-unattend.xml /quit" -wait
