Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741475;
	b=WdaJbVmk/nZ0liOX0CSo2G81IoGYA+K15EywbnkwZMhzhyYcjrxOp5itgDcrWWnZXJiQ
	 n1dV7hU9YdEa/rvvnZVzS2jE5zkT8pKUWID6lQwCaLzu/dFFx/qlIm0EHFxD2SfsrjyaB
	 YZv1yvMlMFmijkBZ6ETSIkEKtlwVVV3D9yvPXuF+mNISlPMHdlfCalDevs/xK/2lDqJu+
	 TuYE9hOKqfL664y08YN+6MCqIGv92uofXeQOEVovV86iKi+qRiF6szkN8w+gSjKmGLQwy
	 OOE/mLXycsLooyh3mIgidNb9UGEjDcbdEBlAzQBr2Tr6Rgb3HDVLYoauhbMHaUq+lAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mSvA3GbyVkeORJricJgRQY31Yag8cBTsT/8PwJog2tk=;
	b=4HtB/dzlWlqfC7KFxWn0fQTrvzbAH2RYQ8m621ceLuMKqa7a/FVPNVJdOy19BCk4NVTw
	 TBUNoPjfwoYI+Lobj0fugipfcVg22Ve+2XiRKzELorjOSjAJVsGRIpAVvRIhwui2/hmJZ
	 7PhiwauUapXYoJM/TKnx8/4qTRh5RAnVDcP+LtujNX+MZ1Go43QZPdJqkO92TALB9Jnvk
	 qIb+IDor3oLhVwY9EC8em9qngikkiZoYydLu3Hsog0OYUdRVfvLsLufH1q7L36XeOqAar
	 K8QeI9/wagSUZOM4+E6FSBV8pIjZUEmzds+4ruHXOcZX790OKWHSAHiriWIOItUQchQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KdOWGi17;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FF6606A33F;
	Tue,  8 Dec 2026 14:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FF6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KdOWGi17
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796741475; x=1828277475;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mSvA3GbyVkeORJricJgRQY31Yag8cBTsT/8PwJog2tk=;
  b=KdOWGi17UFwnk3xuk5cwJf8XFmU85rpNff6Ewu5Gx7nexD17pExpI570
   sqriO0tDnaZXOi+7LGt7QQDglXrcV0VDMCXHLbPKBirydjRk/QlV4VA2F
   +q7xEP7NOLBh5BYf8WPccnj5j4IOtSYoF1zCbFSAdlipgwqbuQdHnJ/qw
   JkmkVaRTs+vG/PpLHXy6/FA6I0tLhV69G0zTTcryjyn+Twle8xn/T7DxS
   szg2AHVammJrFH2C/bF/cBqZeU65dnJswYkIchk70Hns3NY6xb6hBd/uu
   NcNtkGxZGsdqgUrfB6aE1JmwgUYduZVjYcveXvznUviQqoHjcGP/aOL+f
   A==;
X-CSE-ConnectionGUID: F3zqNjJ5S0K4DQOu/Xr5cQ==
X-CSE-MsgGUID: XCOqH7LgTkWiAmwge6rxyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5706592"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5706592"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:51:01 -0800
X-CSE-ConnectionGUID: CIOm2MXlRV+0MoUpH4N6rA==
X-CSE-MsgGUID: haf/jZowRTi75b2DxRkpdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15609107"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:50:59 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Cosmo Chou <chou.cosmo@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 2/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue,  8 Dec 2026 16:42:14 +0100
Message-ID: <20261208154214.4116969-3-dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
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

The MP9946 is a 20A single-phase digital step-down converter for
VR14.Cloud. It has the same PMBus register map as the 40A MP9945, so
the existing driver can be used as is.

Add it to the device ID tables and the documentation.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 Documentation/hwmon/mp9945.rst | 6 +++++-
 drivers/hwmon/pmbus/Kconfig    | 4 ++--
 drivers/hwmon/pmbus/mp9945.c   | 7 +++++--
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/Documentation/hwmon/mp9945.rst b/Documentation/hwmon/mp9945.rst
index f406f96ef..4e66cd78d 100644
--- a/Documentation/hwmon/mp9945.rst
+++ b/Documentation/hwmon/mp9945.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Prefix: 'mp9945'
 
+  * MPS mp9946
+
+    Prefix: 'mp9946'
+
 Author:
 
 	Cosmo Chou <chou.cosmo@gmail.com>
@@ -17,7 +21,7 @@ Description
 -----------
 
 This driver implements support for Monolithic Power Systems, Inc. (MPS)
-MP9945 Digital Single-phase Controller.
+MP9945 and MP9946 Digital Single-phase Controllers.
 
 Device compliant with:
 
diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
index 391d49ecf..fbaba04ad 100644
--- a/drivers/hwmon/pmbus/Kconfig
+++ b/drivers/hwmon/pmbus/Kconfig
@@ -613,10 +613,10 @@ config SENSORS_MP9941
 	  be called mp9941.
 
 config SENSORS_MP9945
-	tristate "MPS MP9945"
+	tristate "MPS MP9945, MP9946"
 	help
 	  If you say yes here you get hardware monitoring support for MPS
-	  MP9945.
+	  MP9945 and MP9946.
 
 	  This driver can also be built as a module. If so, the module will
 	  be called mp9945.
diff --git a/drivers/hwmon/pmbus/mp9945.c b/drivers/hwmon/pmbus/mp9945.c
index affed1187..f1c9907dc 100644
--- a/drivers/hwmon/pmbus/mp9945.c
+++ b/drivers/hwmon/pmbus/mp9945.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Hardware monitoring driver for MPS Single-phase Digital VR Controllers(MP9945)
+ * Hardware monitoring driver for MPS Single-phase Digital VR Controllers
+ * (MP9945, MP9946)
  */
 
 #include <linux/bitfield.h>
@@ -216,12 +217,14 @@ static int mp9945_probe(struct i2c_client *client)
 
 static const struct i2c_device_id mp9945_id[] = {
 	{ .name = "mp9945" },
+	{ .name = "mp9946" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp9945_id);
 
 static const struct of_device_id __maybe_unused mp9945_of_match[] = {
 	{.compatible = "mps,mp9945"},
+	{.compatible = "mps,mp9946"},
 	{}
 };
 MODULE_DEVICE_TABLE(of, mp9945_of_match);
@@ -238,6 +241,6 @@ static struct i2c_driver mp9945_driver = {
 module_i2c_driver(mp9945_driver);
 
 MODULE_AUTHOR("Cosmo Chou <chou.cosmo@gmail.com>");
-MODULE_DESCRIPTION("PMBus driver for MPS MP9945");
+MODULE_DESCRIPTION("PMBus driver for MPS MP9945 and MP9946");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("PMBUS");
-- 
2.43.0

