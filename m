Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795889197;
	b=ZSg69CyB3QFVZJqA0RCzXv2TDYD9KxfsEdok13agNHXhDHQTLyDYPnPygFwYyyjFJ334
	 NFIMjReRvaoOXamLzcLRZsdsnbQVVkP2WAan9SiqLfO0PZfnCS/J9uGwx9w/y6hnWCNb1
	 0fqj+RlOraXpo3D5Z1JsDI+RDsT1Y9Exa/PocMey4Khdx22KuHsI97icbJkAVxk+xzvpL
	 cofHybsIv/93gXh36y8yQoc22soqtKs3wM9ztAOCP7t7OtehqYbc0omm3SwusYGZgVRj/
	 slTtMHuQEFVtyhXqsPVu4IAYPhRLH8kkPh0q9gV3N5Y9qIzToqO3w7OTqqWlBGrbJaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795889197;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=jDUsaqBbwNTz4VFun55XTUoCyJOSqvAB1FaWG4o0PhM=;
	b=GqNcnn/DYyrLX7ji36JTgHls3A+qb/VgrCSQaBb43GSQX2W7YERdizWUz/iU3Upwey0t
	 1A6w0o9SMbskkXTI/lr/aQLyqUjvDDnamtDWE1YCZxNHD2IixBVeLyVgP5AjIeXS4nFAA
	 qOsZNv2z22bi7v6ybx96ytQiy0pDlLHZ///Rx5H37Y1iVACYK/uz3PG5znX5Og3Bn3WtH
	 +Rb6f/89u6k6GP0aYPjg5EzzAyYqRwWMUm4YjCp6pLWGMB8ejgdrfDHBFqHSJKZTK3xlp
	 rGhpH+q8dvTTL7ns9iFWgQd/Q91ZHli3ULMuwtd14LDQUfypBxjPlR6ozMg5mZrs72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EeuVQYtr;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C59606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 18:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C59606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EeuVQYtr
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id X3z9xgkPxyb4YXMomxb3Ys; Sat, 28 Nov 2026 18:06:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XMolxgzzDSeuLXMolxkNRw; Sat, 28 Nov 2026 18:06:36 +0000
X-Authority-Analysis: v=2.4 cv=NYvm13D4 c=1 sm=1 tr=0 ts=6b0b182c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=_jlGtV7tAAAA:8
 a=19BMzCTHZgt4kgIeWaAA:9 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jDUsaqBbwNTz4VFun55XTUoCyJOSqvAB1FaWG4o0PhM=; b=EeuVQYtrR1XH4qN/npip/q5qDG
	MYmi1JJ375iL0H/AVL4Ou9jMsWWRhZ+pbIRUJfOR9R/wKYzA1qPpfzzJgbE4skCnb5BYK8hDKXie7
	LblElugWW720CihCXvr4BtoCtLyjFYHzldkB1UPDgY0fhFExrGI0fFbIRYVVdTB0BMQ1HDPuasobU
	LUVlZk4aQncOTs/vhMpIz6IA4vcOyAPonK2/cfEYwZojtxgxAQqVw+afbJx7V/xJv2NWRiYwRu1MQ
	b51pjSOACjQJ+coXz45lgvwISpF3aD1xPf9aO72wKFRl2zclyqk5IJc1tQXHkgrrhH3ugrCtBydHT
	tQqxzTVA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34424 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXMol-00000000Hw5-1bbU;
	Sat, 28 Nov 2026 23:36:35 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Hardware Monitoring <linux-hwmon@vger.kernel.org>
Cc: Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH] MAINTAINERS: List branches associated with the hardware monitoring subsystem
Date: Sat, 28 Nov 2026 10:06:33 -0800
Message-ID: <20261128180633.999191-1-linux@roeck-us.net>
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
X-Exim-ID: 1xXMol-00000000Hw5-1bbU
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34424
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOaPcRXp6/xpENXPUU2baA/SmUR61AHPaTHDJzfvJZKjhgEbAsXC9jj9V6Txyy4T6Wt/NMTpUN8kPluweohnaFkbDphlToMMuPDvcEPgks+k/wId3x/y
 7gTzvw+U0C9LDRwZTjvtWqi5kaVFbdX6/nObqFTngE0JdkKXgvzz8F6Y+OFzduYk51nFGBWfWFX8cuxdAobo1Edk6XvMjPARov5QW9YY8xYvs31dDi0yA21J

The hardware monitoring subsystem uses two of several branches in its
repository. Explicitly list the branches associated with hardware
monitoring.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c37087d506dc..d31c49bdf3a1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11747,7 +11747,8 @@ M:	Guenter Roeck <linux@roeck-us.net>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 W:	http://hwmon.wiki.kernel.org/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hmwmon-next
 F:	Documentation/ABI/testing/sysfs-class-hwmon
 F:	Documentation/devicetree/bindings/hwmon/
 F:	Documentation/hwmon/
-- 
2.45.2

