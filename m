Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887125;
	b=48xQJVcZOtDitQbNEx5BQU9aH/TOnHYoF6p6lY8NIl/lSUkFXIusA5b4t28jPTnhz9YT
	 ZSzUqyFlnvx4gOlk6fSea0HK6aDMqT/fHCy45aXRhz17QiBlRl/0x41eUzWacNfqb4zID
	 d20XvoT+/6ETQxGtAMtFJVYjTTK45lNvgrZu5iTTrJznH9URHBE5ifovGzvbHW7wO9qhU
	 9A9ZRq+C9Nl29ARniHok5UQA+OVIo5xtHFN/fqdZKpE4rIY+JWPONYgWZ/VGyoGimdF2/
	 Scz6jvSpW5cu8rtrPOrQ292W8y4jzw8lNE0XY4aO+yV0NFtacFX/LFfNHWKna/HKHFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887125;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QFi+EkJBdNH2UEOLXeGPwmvFnEVc9SbJ7M6weiH+Pmw=;
	b=YqUnTlmjzGSln4Yhc1QzHHaXDCcpIcatIVDATjRAhmc55gu0Kz9XtAwRJnVqeqUN/2bT
	 6CuHpmQs+g2fmDCqJve11piLDsV63u4lST9WWdfS9uR91iP/zyi6V3aC2m9/smXR+i2MF
	 Ya/NlMkJ4OwqVqqN3d28xV1B1Be0pUEcF9L6IWaKbKdcoYo1uBV6FYDP7GFNPJF2c7aRa
	 deGc5WRBtXSNkGWC9sLqUzj0OYAFlPnQvptv9WBpFGvhx2v05mHBOk3JycoNRay6RNaTJ
	 MP3q2CWqoBxsoEIOW0bAuDtrKI8h6sHitvXcXm3b6OHOSzAPkUbDqzsryBfS1iD/OPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Shl8aP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF6D606A31D;
	Thu, 10 Dec 2026 07:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Shl8aP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887124;
	b=VA98bepthk6w5F3Z95cj0iKYNb6ckveuI2E6FIaplza289o+hUqVVVgl9yoXZoDhd1Kr
	 PGfEgZVl/OFj4J6ICeizA7xrVrEXaHoHGtNAB/v8kDLyvpXEEAkfaFM5zsMXROvzWkyLv
	 dTmur8wQaITI7FZNmJOT1UHhAyydb/uHaIedl14WD/IH0pGUbjJYEdQaNW5oZJkipEfIA
	 TMiNv4y5thLstjyj9zudkQTQcOc7ZQNGKU7tEVI/vTfEp22UgvJxNNfWmH96DCJw4pu8B
	 fZy238hL85GsYjaunFA9gM3GqJjMNwpTlt7kJfI6uk20TOVqAaXS2X+ng+fDuSRomOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QFi+EkJBdNH2UEOLXeGPwmvFnEVc9SbJ7M6weiH+Pmw=;
	b=QfQ0uINaBFFeQd1o6cTVZu6gNOzrfGQslYVBhLeB7BTSKmCSca5yrbsZvj7B2qlxSip/
	 tBDjE3dUgRKSaKsfhK7Y+qeoKdi0k3VfpD9ZSPzaa30GXjm79y7s5BYTa6gnxMvvlZ2oH
	 IopQjC17jfQRipI6QLVbT1vxYyxmjK11SxGqANR3M3KgP8oABO44H3ZQ6bsFi07KR2S0z
	 GQDo34rR1IPdO03nRnNg8a3VBDDGCc9ycftKoHWYC4TH3Rmg5OLo9XprWfEKwiWEsVrtw
	 yv+nuAQncw1KWyGZyTfHYq8EgG/8Gw8muZKIv6/y+0V+r1qJ0PR5RTUuTEKr02sXZoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CAEA1F00A04;
	Thu, 10 Dec 2026 07:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887124;
	bh=QFi+EkJBdNH2UEOLXeGPwmvFnEVc9SbJ7M6weiH+Pmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o2Shl8aPZe0bNY0O5YBtTJLif9kWyVNh1rBOUcPuZsmm+YDuJEZnq1HcHwG5toRLC
	 POS0IXSbucXqJt+wO93O1f6o9kfjDpPC+Yinuzogqm9yNfKggfRKLVsMQs+sytZFME
	 s2zx8LYu9MxbJ1js+m6oBF2bONJ8A+aYs67NZgtMa6Pd560vMg5M1Rm8eGQxUTC35M
	 ghTVpjKph8UMmvTZufSbnuD8McTPdKN38kbspQTsGAmy++bIJeTwX7/QzNb/62SlA1
	 cZ8W/aZSWutBda8PKuJ5vWuTsdBC8rZnPKLlHQMIemVKoLNXNtdxStVAlUZV2iDrSw
	 9v4fJ+MgxcHyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BEE4851E43;
	Thu, 10 Dec 2026 07:18:43 +0000 (UTC)
From: Cryolitia PukNgae via B4 Relay <devnull+cryolitia.uniontech.com@kernel.org>
Date: Thu, 10 Dec 2026 15:18:42 +0800
Subject: [PATCH 2/2] Documentation: hwmon: (gpd-fan) Update Duo and Win 5
 documentation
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
Message-Id: <20261210-gpd-v1-2-299f1027eeec@uniontech.com>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
In-Reply-To: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
To: Cryolitia PukNgae <cryolitia@uniontech.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Antheas Kapenekakis <lkml@antheas.dev>, 
 Alexei Solcanu <alexei.solcanu@pm.me>, Pei Xiao <xiaopei01@kylinos.cn>, 
 Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com, 
 kernel@uniontech.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887122; l=1090;
 i=cryolitia@uniontech.com; s=20260401; h=from:subject:message-id;
 bh=yM6WXKuzRIXNvqiTxjBIgPTknxC84MD4qcLevBae75U=;
 b=tpVOdcuQh025tFkgOJIua3OhFH1XVetH4XU4c3gHvgCB3dNGvXP8jMSODFG5OiCBgYNyOOo8B
 jfKG+7/EAf0AyIzMVOYhmLiTUXYXdabDQrKgPkdyespID+Cn5B88hzW
X-Developer-Key: i=cryolitia@uniontech.com; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia@uniontech.com/20260401 with
 auth_id=710
X-Original-From: Cryolitia PukNgae <cryolitia@uniontech.com>
Reply-To: cryolitia@uniontech.com
Content-Transfer-Encoding: 7bit

From: Cryolitia PukNgae <cryolitia@uniontech.com>

Document the duo board quirk instead of win_mini for the GPD Duo.
Add the GPD Win 5 to the supported devices and the duo quirk, which
it shares with the GPD Duo.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Closes: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
---
 Documentation/hwmon/gpd-fan.rst | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/hwmon/gpd-fan.rst b/Documentation/hwmon/gpd-fan.rst
index b27657d33056..76b7a6d15580 100644
--- a/Documentation/hwmon/gpd-fan.rst
+++ b/Documentation/hwmon/gpd-fan.rst
@@ -22,6 +22,7 @@ Currently the driver supports the following handhelds:
  - GPD Win Mini (HX370)
  - GPD Pocket 4
  - GPD Duo
+ - GPD Win 5
  - GPD Win Max 2 (6800U)
  - GPD Win Max 2 2023 (7840U)
  - GPD Win Max 2 2024 (8840U)
@@ -50,7 +51,9 @@ gpd_fan_board
        - GPD Win Mini (8840U)
        - GPD Win Mini (HX370)
        - GPD Pocket 4
+   - duo
        - GPD Duo
+       - GPD Win 5
    - mpc2
        - GPD Micro PC 2
 

-- 
2.56.1


