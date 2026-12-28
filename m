Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.135.83.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457096;
	b=qGlYp/cRVe36WRCsuWGnkdo0E1UCpkvrmO81aB5mEc2kTku/CRvxnO5wW4hja31QIj64
	 Q/IxxOmCWVSNOEzyIs/CcC1vdMPknbWBO+i+BLstHOosNa2kEA9NQq2U7wVPUl19IKGnd
	 gieQihA1H3AMWntSUTXSmRm/SJZEKGnRPE6wy2M0KUKnuZVZDsTUQ+eCBpLc887BQ9Gy9
	 ZUcqCUiPKGWaiQND0eIq9fWTsdP6t563wzjBuv31+KlY8dVXTK+03LpzPMfN5nborWejs
	 o76Jy/sarUfpQUpLArnrqqJMU0JUjYCdV3yFnQrPAtT0xZcFRoVEnAqITyrNnjs8rcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457096;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1aQGv4yqIQ1XnhV7kMZn9G5ITxaLEVuYq6+M5BHz5as=;
	b=pJHs2IS9nol/QuIGYwCARDWBU3aOIDU0pNKcQdBejRQBF9EV/CHNfYsCj96ovGOcpisz
	 t4RL3u3Kphm5q8nyy6MGRFi6N0SIrjmuZrHKF4LYX0ujRc24KyXEid+YmHjNd25L2mwl4
	 LDd88Z49+jja06NAiUbBmU6wyuVRcQBQg/EMkaq5AZCUJAL8cmykYJ69kTajikbpThnxx
	 tCs+mwgwMVNiCYML1XWyIlydxsEaoQZ64ZvzG/gTpwB7Tdn9x5DQw/z3YFXpHnXRLQJRP
	 X7HXRkZCnLAF92xAWacbhqQClfKx1yTf+ob4wiotvMmdhluBajS2N0uTPPrLQgZLvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=4779.name;
	spf=pass smtp.mailfrom=4779.name;
	dkim=pass header.d=4779.name header.i=@4779.name header.a=rsa-sha256 header.s=dkim header.b=DiH4Dvre;
	arc=none smtp.remote-ip=185.135.83.159
Received: from hosting.adman.cloud (hosting.adman.cloud [185.135.83.159])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D28B606A31F;
	Mon, 28 Dec 2026 11:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D28B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=4779.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=4779.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=4779.name header.i=@4779.name header.a=rsa-sha256 header.s=dkim header.b=DiH4Dvre
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=4779.name;
	s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=1aQGv4yqIQ1XnhV7kMZn9G5ITxaLEVuYq6+M5BHz5as=; b=DiH4DvresWNg+xDvOBvHJL2V/l
	Ah/XBaFJUfMGyIfdKmgJsZdty2mcEVIxLK2EWGDVI4Pul3iTRy0mDqFLnsKtBS2rJFuPVZmsxXqKE
	qxfHvoygUSGa5/UEtqybf4kitQHHXbjaSBXSGIE1FJhDZ9cQxSxv5mppwDBjQIX9JvaE=;
Received: from [212.20.54.151] (helo=localhost)
	by hosting.adman.cloud with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.97.1)
	(envelope-from <e@4779.name>)
	id 1xi8qJ-000000009de-1JAr;
	Mon, 28 Dec 2026 14:24:43 +0300
From: Nick Ermakov <e@4779.name>
To: linux-hwmon@vger.kernel.org,
	linux@roeck-us.net
Cc: linux-doc@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	jdahlin@gmail.com,
	Nick Ermakov <e@4779.name>
Subject: [PATCH] hwmon: (nct6683) Enable fan control on ASRock B650 Steel Legend WiFi
Date: Mon, 28 Dec 2026 18:24:42 +0700
Message-ID: <20261228112442.3672567-1-e@4779.name>
X-Mailer: git-send-email 2.56.1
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

The NCT6686D on the ASRock B650 Steel Legend WiFi (customer ID 0x163e)
uses the same fan mode register and configuration phase as the NCT6687D-R
on MSI boards.

Enable fan control for channels 0 to 5 on this board, and list the board
in the documentation next to the B850.

Tested with the driver built as an out-of-tree module on 7.3.6, with
the state of the hwmon-next tree on 2026-12-07 plus this change: with
pwm2_enable set to 1, pwm2 written as 120, 160 and 89 gives 1654, 2080
and 1411 RPM on fan2. Writing 2 returns the fan to the BIOS curve, and
so does unloading the driver with the channel in manual mode. The same
build has run the pump and one case fan of this board in manual mode
since 2026-12-08.

This patch and its changelog were drafted with an AI coding assistant
(the pi agent with the GLM 5.4 model), which also ran the tests above on
my board with me present. I reviewed both.

Signed-off-by: Nick Ermakov <e@4779.name>
---
 Documentation/hwmon/nct6683.rst | 7 ++++---
 drivers/hwmon/nct6683.c         | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index 8cef7fa..cbab213 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -59,9 +59,10 @@ fan reported by fanN_input.
 
 It is also supported on MSI boards with an NCT6687D (customer IDs 0x200,
 0x201 and 0x207), where pwm1 to pwm8 control the fan headers reported by
-fan1 to fan8, on the ASRock B850 Steel Legend WiFi (NCT6686D, customer ID
-0x164a), where pwm1 to pwm6 control the fan headers reported by fan1 to
-fan6, and on the ASRock BC-250 (NCT6686D, customer ID 0x162b).
+fan1 to fan8, on the ASRock B650 and B850 Steel Legend WiFi (NCT6686D,
+customer IDs 0x163e and 0x164a), where pwm1 to pwm6 control the fan headers
+reported by fan1 to fan6, and on the ASRock BC-250 (NCT6686D, customer ID
+0x162b).
 
 pwmN_enable selects the fan control mode:
 
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 13f4de3..3bc892b 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -1938,6 +1938,7 @@ nct6683_setup_fans(struct nct6683_data *data)
 	}
 
 	if (data->customer_id == NCT6683_CUSTOMER_ID_ASROCK8 ||
+	    data->customer_id == NCT6683_CUSTOMER_ID_ASROCK4 ||
 	    data->customer_id == NCT6683_CUSTOMER_ID_AMD ||
 	    nct6687_msi_fan_ctrl(data))
 		data->have_fan_ctrl = data->have_pwm & GENMASK(7, 0);
-- 
2.56.1

