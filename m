Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887124;
	b=gA75df7gpLAhFN6leDilro1939YdI4xOdhRvxITBxQ41L2FtiMqnxUTzZNAjlsQHzG1X
	 6okapbgRQzOf7u0e7Bt/WVQDJDw7YJZyI6CKRlSvodjE0fIxmUAvFQ9Mn1wOs4tbgV0NG
	 00m3A7i2v66mJeg7yZya9TYel/r7OcHr2Jo635LGJaIVC7d5okHScfno8OeSiLZDP8w7z
	 BjkLGX4MQfEhbMY2JLwKSMh4fvjm4138z3PqrR1iNRIk2Xxa3to/+cnAgxkrVPDZMOWLB
	 uYDXahPFmTm8ugiPmud6ym3ACbNMVwi+WorVwYC1IxxgGbT4eIdEL2Qz1/2yxbmcElQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887124;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KL5o5HNXyTrQ6BE/+NGX8ndpiQMNtnnF7S2ABKjqsV4=;
	b=jYtrWB/AqDydeERhcgHfEHXA6hjPT0FjvBpSv2Xdb7OSQYtezdM49uACbVCdMmjNljoa
	 gKMTpo+Z6QSP8yJcGBdFa6EG/dHQYRO2yLnP+YcRXfo1rQE3nGq9YC8HyL2JU3ZaPasB4
	 /7WWQi74DEASfM5tdiMkFw8QTiy8sC+G2O9F8M0VikYGpM0s0WfKTFtuQeFLHEu/nZDIV
	 WA8xKFzm9eyYNrF7bJ3/1vW0LENgTOoanREFUQ+PRFvZ4k6aeJx1IeSmoEVrM7hTcJncA
	 oGYzhqE5mju9cOMTO2ixXB7D2z0804+xw9U6Wb9W/uM5yFfIQsTyCqX9a0jCiA6jLBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQBwToo2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB25606A325;
	Thu, 10 Dec 2026 07:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQBwToo2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887124;
	b=aDLFeYytbEirgpU0t82AGCQXCEW0eDCB7BjQx0YhfS/pEzbaWIlvYhyt/OlEbKwXukOx
	 pnI0ejVEkzbw/tk6SskjoIW9y/NqnYfYMgMaCI5K59DjYdH6xN1ckJlhTZU3R9+Fr0bQg
	 ysvTHNnLPbquWl6F2wnVdhHLZafDQUdgMvqCfR7send6KbP3E2EhuGlmheHUrnD7EKwKb
	 P0JM2yqzUQeTKOgcgWMvWv8xlE3HgSr/ajsQbzvOqMCdKX4tMqnh8/jH2l7//8MFecyMJ
	 5Osi5+IFh+IynF0NYOqGDzHxhtfP6vRpQMODGHU2OFtbYdM3uA4Taof5d0wd1N+3lLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KL5o5HNXyTrQ6BE/+NGX8ndpiQMNtnnF7S2ABKjqsV4=;
	b=hHGn/hIwdrqC2YMZ3Z3FMkYaupmP3Wjl3iH99dSEnkZTo0586azhijWH2BRKvyko4UWi
	 s6zWCTxNBpal7BiwWnoikpy5nevhEeL3DQptO3exJEILvWixvPpeTAh0ewHFww1Lg6M13
	 VbvRV1ap5QxmgOaBoo+CpaJGYqqpNyKRnVqi72i9B1joTJW7bqI6LFtB5dgG7OHS7+Vx7
	 9qmmYJulnlMNNIdvA6oFnYLpDtbKVlXabuimLm0ynHnFoHb7Xc+19CMR3UuL77DGaUdfb
	 T8m5hYExa8KUA/zwSmqp7kKSce5sdA3evBm/Lp1INJLVQmvCeWTrdSAaX/IyTV0hmUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DFB51F00936;
	Thu, 10 Dec 2026 07:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887124;
	bh=KL5o5HNXyTrQ6BE/+NGX8ndpiQMNtnnF7S2ABKjqsV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hQBwToo21WeO3V3TEAMVpsK0fBcp0w/XODOIgi8HaFoTAdsUmEuL/917ZAQ+RwLdi
	 ncYmAk2m0CKv9XhEJZfgX5REJcHNAocKj3njhxAmtuCEcrNcqj0RbNEUTdpnMRN1Vo
	 Hhzrc8Xr+KxH8LPlW25r3ZI0zG37gHLRKU0OvFK0BNcmTciehWnd74QxeiabHHT7RZ
	 FYTQaB1lwWpgu6LUe2WS+pb2C38lo3pRwIxbNV1xHHpUVTqeRPznxXeKLnjTdnsf62
	 OdoT9AoEx7JeBKYiXp1toDayQrYsvkGWCjE6gr1zw5LI3qVRgA25q2euo6TUVJVhau
	 U2ZtW6wch/IDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90E2C51E3B;
	Thu, 10 Dec 2026 07:18:43 +0000 (UTC)
From: Cryolitia PukNgae via B4 Relay <devnull+cryolitia.uniontech.com@kernel.org>
Date: Thu, 10 Dec 2026 15:18:41 +0800
Subject: [PATCH 1/2] hwmon: (gpd-fan) Allow forcing the Duo board quirk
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
Message-Id: <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887122; l=995;
 i=cryolitia@uniontech.com; s=20260401; h=from:subject:message-id;
 bh=r3RzHgBatEHHy60wsivNSC8QynoA8cfwiHLZOcwPCaM=;
 b=GnkStaLk9JwJ819y4P2EjOApr17IwO0VJThhGjMdTtxmpYoimhunYoqXqP5Jy4nCR6a5NLDJh
 rYrASHrJBNuAiJg0Cvft9iGIcFqSArt74QuNXFR2WXBGmdqT4ZIlwMd
X-Developer-Key: i=cryolitia@uniontech.com; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia@uniontech.com/20260401 with
 auth_id=710
X-Original-From: Cryolitia PukNgae <cryolitia@uniontech.com>
Reply-To: cryolitia@uniontech.com
Content-Transfer-Encoding: 7bit

From: Cryolitia PukNgae <cryolitia@uniontech.com>

The GPD Duo board data is not listed in gpd_module_drvdata, so the
gpd_fan_board parameter cannot select its quirk explicitly.

Add the missing entry.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
---
 drivers/hwmon/gpd-fan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
index 547d6d0bff54..ea9b51a053b6 100644
--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -244,7 +244,8 @@ static const struct dmi_system_id dmi_table[] = {
 };
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
-	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, &gpd_mpc2_drvdata, NULL
+	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
+	&gpd_mpc2_drvdata, &gpd_duo_drvdata, NULL
 };
 
 // Helper functions to handle EC read/write

-- 
2.56.1


