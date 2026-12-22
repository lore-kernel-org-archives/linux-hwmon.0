Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976716;
	b=fHsy9eZg+uDxmQ8Vah5hCBp9IjYaMeHQhDpN7A8UF79WIfCRgmi1ZEy0z5glCyZ5qAF3
	 k6riRcLJaqTtkyTr7P1FZVY2mfOarVtqnzjxfr4IhFTkwkDK3MXgX0rRnyqVhiac+VT7F
	 i5VhMUhBUKbDzQTiYfvoZs6fuG0NDa6bkQsgHwE/9ybRurfsR+zxjJcx0LUDhGWz3VJMh
	 C/iM0cz3TqNWTIUiESewxICXCip0xczaQzBjC59wW21ZmbmolxpG1TzJ0IjJQNazq1TsK
	 o0L7LUW44ElDhJml8s+Wu9eKBiMDaz+s31cC1d2Vq+A81DYwPS8nN2PMU4VsNTKv6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976716;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=h5xbcg7t0k3zW3dqfcpucrzMXxXRFunhN4+gZ8QnjuA=;
	b=u7dUirUVNGRhidos3KP2jPwTyks/jhnVSfwAJ7XTbaPiNeNSRcl04pkOhNbvRwm3Inwl
	 DxMpP5/ss+KMkd6Iq7jaR2Uzu59EDBorxwCS6Wz2tVJJSvhIp4XyspH+zGzY9eVmQR4mU
	 W3kKT5FIlhOFfG9F3YAQY4KHdXa2c5W+HGF7LCc8PKNIaz6g/7QKD7v5fJd8bC1BxycMW
	 DE3xxSeaC+7sajwL/sLal3C3XLw5PK2OtGtR/Lj75uarmnQZ26yT5J+uzAzWfg34qJ1V0
	 yA+I1I3MUJlAu1gTjwArVwY3/JR347vaJKgEvZARomVbOUeq/aUCHf07M4gw4Av+B1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qRHAYJsN;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25861606A33C
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25861606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qRHAYJsN
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id g6zKx6xDEOOJng7sRx5Zlm; Tue, 22 Dec 2026 21:58:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g7sQxxP2Okya2g7sQxSYc0; Tue, 22 Dec 2026 21:58:35 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b2af28b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=_jlGtV7tAAAA:8 a=FlgjHuZR7zT5IdP5zA0A:9
 a=CjuIK1q_8ugA:10 a=-FEs8UIgK8oA:10 a=FO4_E8m0qiDe52t0p3_H:22
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=h5xbcg7t0k3zW3dqfcpucrzMXxXRFunhN4+gZ8QnjuA=; b=qRHAYJsNEWxMMFBUReQb2SPetn
	2p/4aypzPdMcGQuQN+wd1fGAQY7hFTaTOJwyLl8deUtj+OrDWEtQyzxKVABjWucffFRA+kv0eSdr5
	MerJIqqiFqwWsZTfCz2wzAS/NlTUzTrsZriNTWJp3/vdXPuXLRvxPTdBoo6WE5dOCtvpT6uOGfPNX
	h3tsaFfJkfBZXM7i2w8t834OPcFTmLlUFBCHigUllduPSHDnMyFPd3cEay6xj0LnY8DdA2s2Z39Em
	XSuFRYHtsDaQ+vRZcCmOlsoHnQgcnY1uyX1y1OMGZDRWyk3T701Y//RXh2gAz04YovN6MrMRx7j9D
	SAdrlxdQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39560 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg7sQ-00000000QQK-1Fi5;
	Wed, 23 Dec 2026 03:28:34 +0530
Date: Tue, 22 Dec 2026 13:58:33 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
	Qian Xiao <heyheyco@gmail.com>, jdelvare@suse.com, corbet@lwn.net,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] hwmon: (asus_wmi_sensors) Reword BIOS
 upgrade advice
Message-ID: <a2571f4f-bdf8-4b08-b3a5-32084837f01a@roeck-us.net>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-680-sashal@kernel.org>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221171316.1184659-680-sashal@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg7sQ-00000000QQK-1Fi5
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39560
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 33
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKgwVjoy/uRSKBjQucQlhrFDhMOZHXSw75bGab9eY5jmaHF6N5aAdB3hygPyOxDqYMCXgkg54SaEVAVqPX1q/uBjYnpwrFqAe/ae85HK6QP1T6rbBzZ1
 4iTtY3paM4uFBFTG0wqJ/P+ndGtN+LNBnKUvLnkoeKVqoDQa4OOSyjwk2T+zLZAVT8zuZTyzLle0IMxsadr/6/UwqxUZDZhzud0KjWKfVUwDepL+YXstZ7s1

On Mon, Dec 21, 2026 at 11:59:55AM -0500, Sasha Levin wrote:
> From: Qian Xiao <heyheyco@gmail.com>
> 
> [ Upstream commit 58d7d43e48044642d22c4c7afc4c5b99103dd684 ]
> 
> The Known Issues section suggests that upgrading to a BIOS with WMI
> method version two or greater should rectify the problem. However, the
> driver refuses to bind when the BIOS reports a version below two, so
> every system using the driver already meets that condition and the
> advice does not help.
> 
> Instead, suggest that upgrading to a more recent BIOS version might
> help. While at it, fix a typo in the preceding sentence.
> 
> Link: https://lore.kernel.org/linux-hwmon/CAFGXJCm6ZWK0NsFhZ1_ycgYtTTT3nhqj9mose60t+Rrry1aPvw@mail.gmail.com/
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Qian Xiao <heyheyco@gmail.com>
> Link: https://patch.msgid.link/20261016163509.249020-1-heyheyco@gmail.com
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

I had previously asked for hwmon and watchdog subsystem patches to _not_
be auto-selected for backports. Is there some formal way to request that ?

Besides, I really don't see to point of backporting documentation changes.

Guenter
