Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741470;
	b=WE+ftoZ3dr3sODG6oM9xMgFvFllNppE48tKTuuAoZhSiofxHRlCrLCg0B5PgIIOgz+lb
	 7x0WjGpNLxqZHoWJgVCoELg0CrraeK6BbDO1UVXTLABt7Yr9E8BXBDxj2+ovl1iddaMYU
	 rkE+9GyEHUXPAeyHq2CSaip0gPNfO/0aAacc7s+U1OwxBBuO6CNEz+PeV1y26Y6L1Ktpb
	 e7lT43S5Dac6IW/n5R7jXKdiUWxVD6KCSwmFVJJG6yZoVa7Z8hUTeXyDrHvzUSIz39VLt
	 8VWoZ18xlrSt7nNZeV80vBX9KLNXr5azxUYgN3BqFtgh7D9ecavqooLCUC6b9r+gVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XIEHhv782HsS9EUgTBQkob+5Kbq6dn/PRhTXuKaJ36g=;
	b=y7jkNpR33Oiw4fYUiHEXctlVSNw6jShbYgHnJlA5b5iIFb+wKbPSPN0UF5CKixuZnpSd
	 qJoLvOMelAHlRbVU/8xA7j8A2SSSZoJr3JFk69gYeX2rXOFX6N8ORtO+cxnFgmwgUWTPu
	 rkmDn6in+IoZW/3/ED5cDe0bJN3sRvlkvw+qHzRKLANZUIIQIgHRuf/z7TQvgJkrWX4lf
	 BPSRHnhrq9guyiRftL8wj/F7ikEDsIdlrnxPxKi4CbSiwM/XFCgWNBjEsaxYNMr3DB+TM
	 IGwk5cJ20eHFB3X53uU8f3hVFeRz5C2jkPgwmmLtS9JMo0xxTf9P2IDd7ezO/oEFmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cTwgGLRK;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665EA606A330;
	Tue,  8 Dec 2026 14:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cTwgGLRK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796741470; x=1828277470;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XIEHhv782HsS9EUgTBQkob+5Kbq6dn/PRhTXuKaJ36g=;
  b=cTwgGLRK6nDDzjHec7ctt3ZCUQ3n86GZAb99mkzajYGek8zP2u/tBcEW
   jW/3WYTXCpSPhViyCNoECbTwcgao2NL5VyplMhYJaBTQzZ9kCCwYy9SNf
   /61JexA5H3XkzyBYyNgqXf1t+NQ6c/YUToYSntg+ZPFpIfCo3NXqG5Wa+
   joZYMhUf+Z1x8xsrxinnishlnwjcpOTEaLCuvyEacbcWV9tUR2GzC3U2L
   YqSJCs4t8dZVXp1zjprvbOG8C2YOKGM65nH7C7xal1H8C6M6M78E0ecx2
   WODTBg7Gx0mJ34A+SR3nQUgDv5mq8TOy/UM+wCkw9FfYtYlgh+Bj1bvP0
   Q==;
X-CSE-ConnectionGUID: xacEBsTIRT2z6+SJFa0UYw==
X-CSE-MsgGUID: bQjW9pd8Tj6IQkrOTW70zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5706550"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5706550"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:50:53 -0800
X-CSE-ConnectionGUID: 88p8h6GPSPCNPgH8vQSROg==
X-CSE-MsgGUID: AxsNYOZQRf2ueV5CIyvCqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15609061"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:50:50 -0800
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
Subject: [PATCH 0/2] hwmon: (pmbus/mp9945) Add support for MP9946
Date: Tue,  8 Dec 2026 16:42:12 +0100
Message-ID: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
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

The MP9946 is the 20A variant of the MP9945 with the same PMBus
register map. Add a compatible for it and let the mp9945 driver handle it.

Dawid Glazik (2):
  dt-bindings: trivial-devices: Add MPS MP9946
  hwmon: (pmbus/mp9945) Add support for MP9946

 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 Documentation/hwmon/mp9945.rst                         | 6 +++++-
 drivers/hwmon/pmbus/Kconfig                            | 4 ++--
 drivers/hwmon/pmbus/mp9945.c                           | 7 +++++--
 4 files changed, 14 insertions(+), 5 deletions(-)

-- 
2.43.0

