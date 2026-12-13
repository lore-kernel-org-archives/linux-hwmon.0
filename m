Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186288;
	b=JBvVEBtXYHPi/ZjWkFyXYawWT9YldSLzYS/2hGyE70AZURtXa6yGjuxH+IOwG/+UsYty
	 a5qpJzaKGzOzhvWahln/LsyCrXRiq+qxdb6GydStFeTJ3hL83m6bSChxgvVG39GpkyLH4
	 V7bQWEPG0aG4887dce9H6LbMqybiu3Z7MiChiEEKsTSPJGm1kqkM+S123UgeXY8SWR/g9
	 7SpKISXxz4/pXx7bJt7Wha/yVoJqgdAm1mB51ewoJ8O5jEC9NQTWKbGzR7vWsZQvAaGGP
	 veb7oRR1XiH0LuxBeXqlTQnqviD/ATZUY8VE9++bjRLG0fwM7fatA+zTocvJcBpZCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186288;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=u8XtGl7GOKqkpXvxvG73CG4QfcargFJ/q25L1GogByQ=;
	b=r0lXbz5rCPBaDauiZmvyMpR8gdAE3kJuY+LND6DVraXkbI1lNQMUCvadDZ4SRPd01DGh
	 vNS9QlHAJfk4hNS++ceyOv41KVtc0ayJx9Cc3QsuDKYv0b4Xm6RC1sKSZr405wW3asdv8
	 iaueZ+R9cKeTmvmFk27qHyzWEnkVR0IpDYxTO3AHdTKQlaWIMZI4kbQj3Pm/7kCjvHdqu
	 ZWvJrkOQBYh3vKTpw4IdrDJ0yCzkdQRq8y58H7KjHfM79rSKF+EYT96JUeNSWX0ZN9eVT
	 TsrqGY7fD0YkMMIXV32YwEe70KEOM8CIrfmyflO2Otuve27M0KXrb4r4q1+BPS3Qqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=4dWmWw3i;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82E8606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 18:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=4dWmWw3i
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cUCKxsuSWX1kwcoFbxUbV2; Sun, 13 Dec 2026 18:24:47 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id coFaxeSyK2M28coFbxRptX; Sun, 13 Dec 2026 18:24:47 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1ee2ef
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8 a=xNf9USuDAAAA:8
 a=_jlGtV7tAAAA:8 a=k3yMjMHNnXESv5g_mgAA:9 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=u8XtGl7GOKqkpXvxvG73CG4QfcargFJ/q25L1GogByQ=; b=4dWmWw3iD2vj1Ow7pY7Yy0kruA
	YZCJ6hzWVP097SYSZ2vymwywtk9F3FMtPCE5sikKelGnz4FIa/C03eOn40bvCm/f0lRTpnUnmrCKX
	UvzIiRS8lh2JpE6gx0rkVme4qRkwbV5r/9ZLnVxjWe05p4WN9odE2oL6ZJHcXKyV3eaZlq8UANtuY
	FEm2tLVb5Lwz7jpgqghwMNquXwvicikN5nUd5RThAWb/2xqUy7wtth/ojnjYYZHw62JW6oKPyg857
	hSvHDu4mGnFLsYYo1e8HHxmFrbsczXTVcAeXtZtt7HUCqfX3p+T1qrsiY/kratTiRYfBZsDnzjZUw
	FAL1pw1Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33474 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcoFa-00000000GLU-2NZf;
	Sun, 13 Dec 2026 23:54:46 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Hardware Monitoring <linux-hwmon@vger.kernel.org>
Cc: Emfox Zhou <emfox@debian.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] hwmon: (core) Only set show/store callbacks when permissions allow
Date: Sun, 13 Dec 2026 10:24:07 -0800
Message-ID: <20261213182407.658483-1-linux@roeck-us.net>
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
X-Exim-ID: 1xcoFa-00000000GLU-2NZf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33474
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO0c1am9kfVV6TQ6QVLDkwxnU0wuY+QV2t6xUdRFvs6rI7XANqfDB/vxg+/Mo7PH7knW3tslQOtVKO70yasQ29xjE87bZN50eXUQ/LUg6LhdQDEkk889
 fHMM+u+7aKvi8JJh8dckMqcT7CyZOmnHYpe5XMjMrvayfOMY1iJBl2yUl0QD0TWGs0gPv/rV/xVf3+VaI0XGqWg3ePonOpuOAk5r4SDCpj6owYQVFgo8k0+8

When generating sysfs attributes in hwmon_genattr(), the hwmon core
unconditionally assigns both dattr->show_const and dattr->store_const
regardless of the file mode returned by hwmon_is_visible().

Sysfs and kernfs do not prevent privileged userspace from broadening
attribute permissions via chmod (e.g., "chmod 0644" on a read-only
attribute or "chmod 0444" on a write-only attribute). Because
dev_sysfs_ops always provides both dev_attr_show() and dev_attr_store(),
opening a chmod-broadened attribute succeeds, and subsequent reads or
writes invoke hwmon_attr_show(), hwmon_attr_show_string(), or
hwmon_attr_store(). This passes unexpected operations to drivers that do
not expect reads on write-only attributes or writes on read-only
attributes, and causes a NULL pointer dereference if the driver does not
implement the corresponding ops->read, ops->read_string, or ops->write
callback.

Only populate dattr->show_const when read permissions (mode & 0444) are
set and dattr->store_const when write permissions (mode & 0222) are set.
Because hattr is zero-allocated, unsupported callbacks remain NULL, so
dev_attr_show() and dev_attr_store() reject such accesses with -EIO
without invoking hwmon callbacks, matching the behavior of standard
DEVICE_ATTR_RO/WO attributes.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/sashiko-outbox-266975@kernel.org/
Fixes: d560168b5d0f ("hwmon: (core) New hwmon registration API")
Cc: stable@vger.kernel.org
Cc: Emfox Zhou <emfox@debian.org>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/hwmon.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 6cfcdb9f60b7..8ada16c61c46 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -560,8 +560,10 @@ static const struct attribute *hwmon_genattr(const void *drvdata,
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store_const = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store_const = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);
-- 
2.45.2

