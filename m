Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741473;
	b=IR52EmofbL8sBavLBh09BKEVOM/f92aFFVlwAQDhTzEq7TZYodRlkiHVrweOMzpO+GTW
	 Ju+X0Ft1dKG5Xp+n1jaMT9tcHJg/m1A7iICeQrqgwS/+cY5LwIk92MZJPeXMbYUllN3aC
	 Ga6h3uxHLy4+tx43wegWdxaqCVXpsu9bkDPSlzOG4HEFp/Nv2Hj9BWlc/Y7uvwlp9Atel
	 c+BkpR2AMB2F6JgpHsgXFMwT8kbh1qhOpcTpfuqTZdKODMC4j1HHbd1/eDGr3v+BtBKZ+
	 kOMt40yUOFxvjxuTdrXWgB1urPCrCTtObbB4EytGX6fg2EKx+dd6DS1ydbG+njsLkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741473;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aLRiQLwaZhbHAciVeg4wIugK7FrTe9DHO4O4g5SZQRA=;
	b=z/i3x1FxD+vKyJVmyxEVAkgYoVyX66iALPIH6wLf1I3TNeYlCeoaRSxXFK+U0eXq4xIC
	 ZRGzMOr01pYQzFjNfXq3KCODP6Mpu8jw8YE1s3Ncr0raBf54oC5F706ljaaoGUTxL/rjw
	 qiNxRUMYoz3H5sKo41nfn2uggVyKPUWX++s+BWXpJSSS91XhvWbHycdc/Uj/TQtDwLHqG
	 /b4sJvD33PrxRH3oUO91GPShZ/BJwzMBQN4Xs5izLZJPLBOVZVKSvZtcBEKxdSGVl027t
	 r7LBC6ug9A12q4K1nJeHApuFfRHNTCz9Qh+bqrcr9fadr4CHYe4UrRxDDcJkLOI3g2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUeKOH7U;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDBE606A680;
	Tue,  8 Dec 2026 14:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDBE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUeKOH7U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796741473; x=1828277473;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aLRiQLwaZhbHAciVeg4wIugK7FrTe9DHO4O4g5SZQRA=;
  b=kUeKOH7ULQr4wbvwEF5so5pGwK0UY7XbFSYkPl93X11YXffDr9jyo+Qq
   bd6JZv3COBox2kOdYpgz4hbPG02/ujTO1zWfnFw2VP9NL0BEP+aliVSp9
   jv0k1E4Vu3ytYZA6OXPLnhsDH+sB5d6SdSw7WAEL+2EDy/HitgfyXNBp5
   RhEB6LglwzzEyaKPQgGoSav6kh3v9wThiej+ZmCuVKXgwGkqj6ObVn4xM
   0rt5dqT7qYYzUdnTnK0a9E47sWHwa1BOrI0pnOnpdx/DKU2IcNnGQPrSi
   1VtdjI972NFofWl5j65OY5kZ9QYufkQY2QXVtQsjuvSk7nL9SoLvOrNc7
   w==;
X-CSE-ConnectionGUID: NWmxBeR3QruxwH7IbSXm+g==
X-CSE-MsgGUID: MLY0gihnRWCrR7vjraL9RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5706571"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5706571"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:50:57 -0800
X-CSE-ConnectionGUID: 2ZgqQwO4RPKFmwauSS6PGA==
X-CSE-MsgGUID: S/hLSsGSSYm7sJtql3+U6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15609081"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:50:54 -0800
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
Subject: [PATCH 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Date: Tue,  8 Dec 2026 16:42:13 +0100
Message-ID: <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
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

Add the Monolithic Power Systems MP9946 single-phase digital step-down
converter. It is a lower current variant of the MP9945 with the same
PMBus interface.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 Documentation/devicetree/bindings/trivial-devices.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index 4815b8452..d30397440 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -367,6 +367,8 @@ properties:
           - mps,mp9941
             # Monolithic Power Systems Inc. digital step-down converter mp9945
           - mps,mp9945
+            # Monolithic Power Systems Inc. digital step-down converter mp9946
+          - mps,mp9946
             # Monolithic Power Systems Inc. digital step-down converter mpq82d00
           - mps,mpq82d00
             # Murata D1U74T-W power supply unit
-- 
2.43.0

