Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095731;
	b=FfcnmSTVJ84N6EczgkHDinpIDbF8LgQrgc05eb0fIWHD4WPTgM/kIoEfwTp3E5w9/n0O
	 T2fIzu/nE43XTUgs88MnYvhnkBhz+7nRU2DGpv9qhFAtpMpkewaT13xdCaNem2o2DH3BB
	 ADLJoGGxyUX1dAepAVFoeRlajW/gSjwUbm0KUEn3AGJPG84quJgUUOhnyUzGCj6pSAw75
	 8I3LwsCt3CwQGh7j7C+vepWMfCdx9+vH3Yc8wfA1nFOHz2BKxV80znhRGQPUR2OqL2+FP
	 uWnom5exJtWhdY9+n68Uepze4IoB8q4Z9jueVVtGHpNzKS2gW7Wx/4RdWykEN4T1qbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095731;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=3p3zO6knPgchGU8ztT/goHQVhKA3n/fv4ae34fzcUkU=;
	b=J0N9TpmTR+mFQhPYduK3oiiDjTUkumQ/IVHVW2guN2RQe3jMLbeY5Vyh8kiAhID8352f
	 zt2JJRBWMMAJeMkwVGYi5JVRR7XMYWnVXSvgkeu8fyRh4Zrd0micGRGTLctY67XIvYokc
	 wG2E0WlK5UehF9+B2pvxpIYV6tM5QXKI/SeKNChmpck3hc79VhLN5J64+itjmqyi+FwNB
	 Ac8CIdo/0yDMQMqR4447MVvxr5eU2ephS9tC4AgjX9hDLleO6e2sYI6zFQhC03O4Oi1Or
	 BgrxmEuXH04VMNknw2Q7PvxuuK52n/FPqda0+fkgtzyU9b733Zb2H6B3loCleGh7rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d1lZGEji;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62333606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62333606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d1lZGEji
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id c9aux5QVtOOJncQh0xkcL8; Sat, 12 Dec 2026 17:15:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQgzxpT30uGcDcQh0xmS2E; Sat, 12 Dec 2026 17:15:30 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1d8132
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=Vz5oU3PLIFWRNkUn3DUA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3p3zO6knPgchGU8ztT/goHQVhKA3n/fv4ae34fzcUkU=; b=d1lZGEji7j7VTrwE8qyLjeNF4P
	OKecNuuNpupbe+Sbg9aO0mq4SNQsGX5gPww9NerPr9O+SwtGLu5sdjVK0NjjM4WwXaY2HTNd3QfZJ
	9P++zC8ok06QH61vuOeAQIU0oC9CBZjQR5ZFT+lP5ILkqAqlI28SJXIn5GKfj7G90k0ifVJik+5hq
	Cd5FQI2v2YbfIr4HpASU8Wf0o15FTviS1KylmzSiusjmT75lJDZpfue759ZSyqwM9YqYjqErO1lIv
	OrMjdpX7VhRZRnAo7/O9+NJevcr8onFcBCd7Hhry521NlWeSe5AxgAqmAnKa7Q5p/2YDtSaMAhv2+
	8uKEYXvA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37432 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQgz-00000001DWD-322p;
	Sat, 12 Dec 2026 22:45:29 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] hwmon fixes for v7.4-rc7
Date: Sat, 12 Dec 2026 09:15:28 -0800
Message-ID: <20261212171529.3870636-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQgz-00000001DWD-322p
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:37432
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHW2o54PEZJPpz+HUBOlhLy/QvfWE6QkXJCfFqtfKD8L4pOCHVsFEkeidJtiDrQigbbi1LBz0RznVsGjgNxaZgBxAY87bG21uA55TeCztbGa9+9SUKa+
 rvc8VlEl5UFvE9fEmVf2BfD5rnAX5oagYRzBPUMuljDgnH/dUHRAtPg0BhvbNbZzrCmewIp9qxiW+PMHGpKmScxaYR2XwGR8yljKQQrqgF+ao0hqAuUQdaPS

Hi Linus,

Please pull hwmon fixes for Linux v7.4-rc7 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.4-rc7

Thanks,
Guenter
------

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/hwmon-for-v7.4-rc7

for you to fetch changes up to 4bd63e904a2b8871eecfce5b96fd73dc5e607f96:

  Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation (2026-12-11 06:34:35 -0800)

----------------------------------------------------------------
hwmon fixes for v7.4-rc7

- aspeed-g6-pwm-tach: Clamp duty_cycle to expect_period before scaling
  by clk_rate to avoid multiplication overflow.

- scmi: Keep sensors when SENSOR_CONFIG_SET returns -EOPNOTSUPP instead
  of dropping all sensors on platforms without configuration support.

- it87: Clamp voltage, temperature, and 16-bit fan limits before
  register conversion to avoid overflow, and fix pwm4..pwm6 automatic
  fan control channel indices and visibility mapping.

- gpd-fan: Add the missing Duo quirk entry to gpd_module_drvdata so it
  can be forced via gpd_fan_board, and update Duo/Win 5 documentation.

----------------------------------------------------------------
Cryolitia PukNgae (2):
      hwmon: (gpd-fan) Allow forcing the Duo board quirk
      Documentation: hwmon: (gpd-fan) Update Duo and Win 5 documentation

James Buck (1):
      hwmon: (scmi) Keep sensors the platform cannot configure

Rosen Penev (2):
      hwmon: (it87) Clamp limit values before converting them
      hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Weidong Wang (1):
      hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before scaling by clk_rate

 Documentation/hwmon/gpd-fan.rst    |  3 +++
 drivers/hwmon/aspeed-g6-pwm-tach.c |  2 +-
 drivers/hwmon/gpd-fan.c            |  3 ++-
 drivers/hwmon/it87.c               | 43 +++++++++++++++++++++++---------------
 drivers/hwmon/scmi-hwmon.c         |  7 ++++++-
 5 files changed, 38 insertions(+), 20 deletions(-)
