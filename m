Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007070;
	b=v4mMFeaBr94+L8W5GxTwPeiA2ayCXTyvK0KJKIcOHNmtR5V3ut4CWkdi5DnPl03dY83E
	 GAtO6mcNQGiYJn2eclEUwcuGH2PFubtl7klVv1YJfBxqJkd3Mksxnq4jncdJ0ZOXWDpRD
	 0ktelKvd/lmJpclJceGUxJ9rHts/BfOXmdXbe2rZRF4sm+kg9SbfHncI58HWFTCZth0k/
	 wmGeoh9zzxWIOmN6T27wuqZp0VFqxEUQx5GB2wSjU8DigxJKAfkFUSzHr2Xu6MrJ3duH5
	 mbX18vH9WT3H1lcnUO3Dp/kBV0AP+bQqZHW/aPjcDJfChSYm03SK+almruGnXxpVk4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007070;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=GvGI15SrgM/lwMrAGTQlhNZKtwm2auFwh4NUfi//6YE=;
	b=hzeDiRtibMPFs9aXkFIUdthoR2OTwtN1ITOeIU2DdcZ8J2z1fcooL5qlpqzp4CqFxRTj
	 Ji1IVI5uja3q5R++g1b6CXVg6PwdJuuo7JQQvvkpkBd+W4rC/ma7XukV2Ni8p7kwyVZ/O
	 cOilKQiobxaTeA2cIyyKBVezpxtsU0GxCYySZ6TAqURUNJS7A49FBtKPNIQvm1BD8nyn8
	 Yqsu+NQ0KpjHWVpFzhBhVdYlgCnY3R4ayOqfRakPgWWVEhEXD1aXFNjPA3tSeiDBCYqjN
	 TU1sRbgOCHjSDzJgsnqlvfPJWCqbQs6431GICq98GNgWQpBUij4ktAGv+I/E3DJsZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="swbqe/mE";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9DE606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 16:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=swbqe/mE
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id bsjkxUyKBVK9Uc3czxUyG3; Fri, 11 Dec 2026 16:37:49 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c3cyxNKA02M28c3cyxWQyB; Fri, 11 Dec 2026 16:37:49 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1c26dd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gAnH3GRIAAAA:8 a=_jlGtV7tAAAA:8
 a=VwQbUJbxAAAA:8 a=xIEnxEUKAAAA:8 a=P1BnusSwAAAA:8 a=02jLcEg26UWwcPCzHaAA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=JpDqF-G6Ufas406PgLIE:22 a=D0XLA9XvdZm18NrgonBM:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=GvGI15SrgM/lwMrAGTQlhNZKtwm2auFwh4NUfi//6YE=; b=swbqe/mEE+MkIpmBj4r7c2N2Rk
	ctckzvINNkmIswli1m16EYkP80nU7gNd8ZHYHPL4SnJHylop7ho8sajreVgdWzTVUV+A0bxoIs3nJ
	6OkIUBlUnhqyszfHioF8U5K6SuA5jhZ7Re8FHTopW+Hd30U8r4PbX8N0XJQy2QMa0NeVPLRG2e4JN
	2b6LnI9/te85d+j0IMcbOeCHQQNfyN1doFjZaar1HUApEYcJCgkOekbj6Ili6PtieQ1/9i3nOwcvI
	wkN7d0izwdkJ1ozbeuFmm2r0T/ctn97FgwsPUkC8742JmRZU37EFOVg5D8uV7jyBMyzyVi2kSYKCU
	9Hh0i8DA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50066 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc3cy-00000002dOV-1WWg;
	Fri, 11 Dec 2026 22:07:48 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Hardware Monitoring <linux-hwmon@vger.kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH] MAINTAINERS: Drop explicit entry for MAX6650
Date: Fri, 11 Dec 2026 08:37:46 -0800
Message-ID: <20261211163746.673577-1-linux@roeck-us.net>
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
X-Exim-ID: 1xc3cy-00000002dOV-1WWg
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50066
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCb6jxgexGg9RPToInHNiXN0+bwLfEEkDxvLsh+7gtoApkNBlAL58KLOKR/N0zevafkeXkGH3WozQluvVRXSbtbG3v+huQs8gGwJACL1iPvNzkTYrSU/
 AhAXGr8XpRu2NqC8Mv1TiPfUt/mey9OlEtkwie53Ebpplg/HpbZewiVRZTgOGhbVRD7ta4y/zNNVvR6afUI4uf8rXpwllJ5vq9gjUUsA6dUx1g0FW5uZxklD

The max6650 hardware monitoring driver has its own MAINTAINERS entry and
is marked as Orphan.

There is no such thing as an orphaned hardware monitoring driver: All
hardware monitoring drivers with no explicit maintainer are maintained
by the subsystem maintainer. Drop the explicit MAINTAINERS entry for
MAX6650 to reflect this.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 MAINTAINERS | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 55b138375991..7a91924d8da3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16406,12 +16406,6 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/rtc/adi,max31335.yaml
 F:	drivers/rtc/rtc-max31335.c
 
-MAX6650 HARDWARE MONITOR AND FAN CONTROLLER DRIVER
-L:	linux-hwmon@vger.kernel.org
-S:	Orphan
-F:	Documentation/hwmon/max6650.rst
-F:	drivers/hwmon/max6650.c
-
 MAX9286 QUAD GMSL DESERIALIZER DRIVER
 M:	Jacopo Mondi <jacopo+renesas@jmondi.org>
 M:	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>
-- 
2.45.2

