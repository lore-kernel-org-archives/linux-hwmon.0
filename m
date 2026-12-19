Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643804;
	b=cyuZvChNw9Pmhatrrgea8Xd/WVKOxvxwxjFFbiQz2jgnK+egzzY3a/kQzrYvwHD5DhLs
	 MdgBbmvKVpY/tkRt3W8eg/XVLSKkWSPo0vmNAVE+K6Qnl5yQhsQnsIPAQ5KP3Ty5QmrD9
	 jiJp3L+HQ/nNIEJarq7FPoVuWe5uKTE7ok9nKHVyb/cBLYZOAV7zqGsSjRDwF0RplT+kg
	 5tFZ83LlPDDlTfa+pr9Qmm2VAetaQpWMgM07uhJQkVOGFTcA4ZsANLeB2fui49FV4dfL9
	 xTsIxh+m1pxoUBo8hkNr0dQ/aM3kL7uV1ymnswy2vpC/8pMyaPuLfJme0A4WRRz94wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643804;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xTr8ij0g8aiK+/IqwwmQM0z5nOkUC6GKPaYAwroXx80=;
	b=JIQoPPgJ7zbr12BEe6TCZE052SlGGxUjYBhbSX7XANYsd7lw5917Q1NUj6/SKKfVaqPA
	 YF75tNWgbmlCG4qGUODPVncezkn/lHonVHyqc07rE3QkeP3MOjf98MtL6ClzqnxLUT/1x
	 tv1ON72fzi7l0ZDd8DncW137e8KFyXgEP2X301gpHZ2K5cpo3AupyUkv+K2rLNCK7vvU2
	 EwclC5aix1CNoakSykg5Gjvxwpu6w2P+YV141ns5mwfXur0uZ4AKTgpq8cNJbc/e2wsnV
	 jx6l5WJLPIYS80AjiRlXAVlgg6RbZ5f/17TsXipVVtQtgBbeBvBLYsUh4V8t06qNJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCBURGdK;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F89606A32D;
	Sat, 19 Dec 2026 01:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCBURGdK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797643803; x=1829179803;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=5bR8DxQ3tTeab3ga0ZUOT3aiHg/0xESsATtV7fBaV0A=;
  b=CCBURGdKYZHgYwJHUJ1q6OZvhro9GMsu/EWJ2Bdklh8bs8DSjRUX7jTo
   Ee5jKJ95iT+2YtMh1vJtQ+KGx0ut4tC3S6a9qSicJTDSuiAGSEmGyH2oC
   +UueoG0FsM16ndxWceObMEXmS3rXXMeJcj1nVJ3nRYi1OFR+7OT1VNoL2
   FLXvwFYFOn3B8Q9guC6FTPINyKJPgImXhAhAsJgPSw1idQpV+rgZBT1ox
   m1Wt4z2TmytwSSs0lhbuiL4fhdxUkYgb9aBOpyK6Dt0LE5lfO3uPwpdOJ
   w/kkaUaKxzc2AfHD1nrPuv02Zzr6w73YnWPgAjO3FjNP6lFsplcJPhEfu
   Q==;
X-CSE-ConnectionGUID: 0rgKWkyOR46t2w7JBSASkQ==
X-CSE-MsgGUID: pFPQilToT06gek0YI4xASg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1572433"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="1572433"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:30:03 -0800
X-CSE-ConnectionGUID: tQkGgzi6R52yVhyHJuUp2Q==
X-CSE-MsgGUID: rLStVqVrSqaF7sp3v469FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18083791"
Received: from unknown (HELO [172.25.112.21]) ([172.25.112.21])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:30:02 -0800
From: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Date: Fri, 18 Dec 2026 17:29:44 -0800
Subject: [PATCH] MAINTAINERS: Add Ricardo Neri as coretemp maintainer
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
X-B4-Tracking: v=1; b=H4sIAAfeJWsC/x2MQQqAIBAAvyJ7TlADyb4SHUS32kMaa0Qg/j3pM
 Ic5zFQoyIQFZlGB8aFCOXXRg4Bw+LSjpNgdjDJWGz1JpuA5Znl6SncHWTrl7BiDMxgD9PBi3Oj
 9p8va2gewVHZaZAAAAA==
To: Guenter Roeck <linux@roeck-us.net>
Cc: Aveline Noir <jm5905938@gmail.com>, 
 =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 ricardo.neri@intel.com, 
 Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797643802; l=1241;
 i=ricardo.neri-calderon@linux.intel.com; s=20250602;
 h=from:subject:message-id; bh=5bR8DxQ3tTeab3ga0ZUOT3aiHg/0xESsATtV7fBaV0A=;
 b=WuyRSoua166HAne/sdYzn6+Zklxr2yg7k6Af1wr+VMKq8E0Ct5qCnXXAWGcbWOhFSO3I0ruwr
 sIfZwPfDjkVBFrm9/7MSok1E/wxesXwbn2QwdomPP51I8Xt6yxL8lgA
X-Developer-Key: i=ricardo.neri-calderon@linux.intel.com; a=ed25519;
 pk=NfZw5SyQ2lxVfmNMaMR6KUj3+0OhcwDPyRzFDH9gY2w=

The coretemp driver supports only Intel processors. I work at Intel
and can test coretemp changes on many Intel processors and check the
driver against their documentation. I have contributed to x86 since
2014, to the scheduler and Intel thermal management since 2021, and to
coretemp since 2024.

Add me as a maintainer alongside Aveline Noir and Asaf Nuri
Bertizlioğlu to share the review and testing of coretemp patches, in
particular for new processors.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index eb2a17a8997e..b9a9bba496c4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6899,6 +6899,7 @@ F:	include/linux/coreboot.h
 CORETEMP HARDWARE MONITORING DRIVER
 M:	Aveline Noir <jm5905938@gmail.com>
 M:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
+M:	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/hwmon/coretemp.rst

---
base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
change-id: 20261218-ricardo-maintainer-90963dc92edc

Best regards,
-- 
Ricardo Neri <ricardo.neri-calderon@linux.intel.com>

