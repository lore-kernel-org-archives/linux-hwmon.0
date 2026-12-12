Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078030;
	b=DFpmwEbMknWrGw2yi9JvRY3Z9YON7Nf0LV9P+XncTJOK4VWXz48V6kiBxWvbYFBd4Cjp
	 AYlLSBB9o9r+vUkXqIv/w8oE/sND/BeTA2gGbaX1FHBIuddqrOyzgSW7YireVUgQYLOww
	 yc0cKKP2A+YlwEXe0HcSaM7yhaKCe3AdD7gI/KNgWTx+lduGFa5oiQ/1kmv3tTdiE0JB2
	 SwhLWHFMGJbeKDbh+4BoM3XhKzsL0teKIxVX3v5oIYj7UbPDUdOzlp9Yk0exXi4YHixi8
	 jILUZzqq1HqFYohnE0YP3z97EEcwf0r43A7wY8zxwagj9iuPKZxkuAaTdbZYSIFaqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078030;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AsMcL9Jz/RcaIm1u19S0vQNwIgl7QI5hhr6fJZ8Yz6E=;
	b=Vci1hrFIKHHQlbp0jHhdASaT6BDTQHksGAEEGGmr9MGW416nujJp1ISe8JtfwdeRY2tP
	 i3DlYuMmjOCOb44pWIU1Fae5gyWf4wOWH9DhxNPz46upSs82xYLRzxZXUyV4ZrenJaDAY
	 KgV3dPQWA2sxUOI74/+jgVoQcfj3GcmCMHmund2oRF0H+sCVkWb1jE4+Ra6fhhBVYq6mz
	 XNTsF7HLbg4Y/bQ/jh+ex8H+YWKVJiZTtN/6UJt0puoGpbU34qDUPcHKrq5XOh0IxKETp
	 dbuepD7jiec4OT84HC4WVkJbjK9U1Gz8NgITFv0SzrPZ2a3S63GmcaF+yASWjQBMjBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=uT1Ujcno;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB663606A31A;
	Sat, 12 Dec 2026 12:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB663606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=uT1Ujcno
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797078025;
	bh=AsMcL9Jz/RcaIm1u19S0vQNwIgl7QI5hhr6fJZ8Yz6E=;
	h=From:To:Cc:Subject:Date;
	b=uT1UjcnoAGcbvHO2/nSf+XFlcvFI21GLrxbdIHdxvUUoIDP2QfnOv+T5JfOlyEruk
	 JxuQwdJzJ/NQaXC5jEdh/j1j/r80ZgMISR/xKMff2O8FE8szHTuoVAI28jovW0aSql
	 sSOXMJURqC/z5bYP87igrCXoZ1C/FYDS9pILW+Jg=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 5160125F; Sat, 12 Dec 2026 20:20:22 +0800
X-QQ-mid: xmsmtpt1797078022t743ow4k2
Message-ID: <tencent_18F034C5E1FCA843BE81B5E944881A60AF0A@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+AtsQttOscndNumzoWFwxbkMTFeEa5bDxlh6BnIDUK20DhgEzop
	 g/XGL9HxIMVkfHWWSPJDekxjhYRizwGADeBJYwLmIp440OiG1ddWLlLZQf95I9yxPrAWQaKPa2IE
	 j7ox/0wdfrD3/ua62iLAzleaAI1fWuKaUiv2ZnSCgLL9wdnBZmaN3RFVMaggPkq24tL+uILYHErw
	 dPKHjxiUOK9UaBLe8mve140baF4mbWzOkAtqYURDZwrMxCwQOHEBHBa2H8qnczzgFgTLq0kd5g+U
	 m8xfwdIE+qtSgbRiXFPp2VIqpaN9Agws3/3S4PdDaErSGwd55HTb+L4Wk+p1VwNkLSmFzECYDhYm
	 FuqIwEvrBHJFee+O3EvRNaLpbvLmoaijtdaydb6Qa4ltyiocauC27rKg87c0mr4v96DNN3Cytx8+
	 9R0vYz644uBseMQ1DFzbKY1XPmHXguwaZ6uH/bKcdJZY8A9Iv0sXyJIRbcTiNHgMqxBCkDuFjwcE
	 mGn76TOi6mcjHeApPHJ68p2ifRSJXXzmhke+J964cWcKSZ3+xgRPOvc7xlgvIFkY6OQDkgUYd2vA
	 8BFl5VEBCHfVUDcZ2UkQY02WP3uT3SqNjer8a/MTWiOiLPgoI5TFAfLGoewbJpM/plD93vRaUdxM
	 l5K/DZi5bMi4o4eVlFfDtek2J6ua5YSvAyV439uC3UAuxjBihK+Zt3QzhDQp1ogk/1Y9Dimhmapv
	 4mq97SzNR1AthHtWoXGzPKzoGKPetM9SLflYOTG8c4mS4FFbzed8skg9UfpuI223ZlUVdnNpmzj7
	 lgG65yWl+cQQrWoO478lwuSxa/gl9UlktIZyIvlQYxg0bxCVw+orR/J9sLM6GckgbJfcjEnIRph4
	 3UT293pXp/afPwdhaxKNdj06xCIGHoTevU838q+OOn0/fYKSbRRoNj5F6P0ltwNrmhnA+1jqJ5hS
	 /iZDBCKvnjOK9Fe1U9GdftjjOyF3MhKAAPONKMIHStRrRyBEGeALuD55FNR6n/AZTu3oI672jg17
	 jf4Y7mdY0xbEAZj6n09amU1JUigmO9TAZHPXpUsxMzzQJA7v9fUJGkp0sSDx0Yz2DTIxb3H8FsEA
	 xM4zeA7//nDY+TQc1T/Hye36Mj7TZ0yfwwwbBe
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Sukhdeep Singh <sukhdeeps@marvell.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH net] net: atlantic: unregister hwmon before freeing netdev
Date: Sat, 12 Dec 2026 12:20:14 +0000
X-OQ-MSGID: <20261212122014.2149903-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

aq_pci_remove() frees aq_hw and the netdev containing aq_nic. However,
devres unregisters the hwmon device only after aq_pci_remove() returns.
A concurrent read of a temperature attribute in sysfs can therefore
access freed memory.

Static analysis identified this lifetime mismatch. The QEMU test on
Linux 7.4-rc6 (292ac9b693fa) used a hardware stub and a kretprobe that
delayed devres cleanup by three seconds. KASAN reported the same
use-after-free in all three runs with the unmodified Atlantic driver.

  BUG: KASAN: slab-use-after-free in aq_hw_read_reg+0x31/0x180 [atlantic]
  Read of size 8 at addr ffff88801125a018 by task cat/102
  Call Trace:
   [...]
   aq_hw_read_reg+0x31/0x180 [atlantic]
   hw_atl2_mif_shared_buf_read+0x6b/0xc0 [atlantic]
   hw_atl2_shared_buffer_read_block+0xd3/0x280 [atlantic]
   aq_a2_fw_get_mac_temp+0x8d/0x100 [atlantic]
   aq_hwmon_read+0x14e/0x280 [atlantic]
   hwmon_attr_show+0x15b/0x380 [hwmon]
   dev_attr_show+0x4d/0xc0
   sysfs_kf_seq_show+0x159/0x280
   [...]

  Freed by task 100 on cpu 0 at 41.533615s:
   [...]
   kfree+0x165/0x700
   aq_pci_remove+0x11a/0x180 [atlantic]
   pci_device_remove+0x8b/0x180
   [...]

Register the hwmon device without devres and explicitly unregister it
in aq_pci_remove() before unmapping the registers and freeing aq_hw
and the netdev.

With the fix applied, opening temp2_input in the same QEMU test
returned ENOENT and KASAN reported no errors.

Fixes: 4c0131539fc0 ("net: aquantia: implement hwmon api for chip temperature")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
The patched module builds with CONFIG_HWMON=y, m and n.
A reproducer is available privately.

 drivers/net/ethernet/aquantia/atlantic/aq_nic.h    |    1 +
 .../net/ethernet/aquantia/atlantic/aq_drvinfo.h    |    1 +
 .../net/ethernet/aquantia/atlantic/aq_drvinfo.c    |   24 +++++++++++++-------
 .../net/ethernet/aquantia/atlantic/aq_pci_func.c   |    1 +
 4 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.h b/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
@@ -151,6 +151,7 @@
 	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
 
 	struct pci_dev *pdev;
+	struct device *hwmon_dev;
 	unsigned int msix_entry_mask;
 	u32 irqvecs;
 	/* mutex to serialize FW interface access operations */
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.h b/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.h
--- a/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.h
@@ -13,5 +13,6 @@
 struct net_device;
 
 int aq_drvinfo_init(struct net_device *ndev);
+void aq_drvinfo_free(struct net_device *ndev);
 
 #endif /* AQ_DRVINFO_H */
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.c b/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.c
--- a/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_drvinfo.c
@@ -131,18 +131,24 @@
 	struct device *hwmon_dev;
-	int err = 0;
 
-	hwmon_dev = devm_hwmon_device_register_with_info(dev,
-							 ndev->name,
-							 aq_nic,
-							 &aq_hwmon_chip_info,
-							 NULL);
-
+	hwmon_dev = hwmon_device_register_with_info(dev, ndev->name, aq_nic,
+						    &aq_hwmon_chip_info, NULL);
 	if (IS_ERR(hwmon_dev))
-		err = PTR_ERR(hwmon_dev);
+		return PTR_ERR(hwmon_dev);
+	aq_nic->hwmon_dev = hwmon_dev;
 
-	return err;
+	return 0;
 }
 
+void aq_drvinfo_free(struct net_device *ndev)
+{
+	struct aq_nic_s *aq_nic = netdev_priv(ndev);
+
+	if (aq_nic->hwmon_dev)
+		hwmon_device_unregister(aq_nic->hwmon_dev);
+	aq_nic->hwmon_dev = NULL;
+}
+
 #else
 int aq_drvinfo_init(struct net_device *ndev) { return 0; }
+void aq_drvinfo_free(struct net_device *ndev) {}
 #endif
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -351,6 +351,7 @@
 #endif
 		aq_nic_free_vectors(self);
 		aq_pci_free_irq_vectors(self);
+		aq_drvinfo_free(self->ndev);
 		iounmap(self->aq_hw->mmio);
 		kfree(self->aq_hw->priv);
 		kfree(self->aq_hw);

