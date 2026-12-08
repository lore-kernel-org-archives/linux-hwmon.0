Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752551;
	b=pdg5gJ6/1Rb6jNR2JKVnAMuoMHKKlgyXadzz+vtYsssBx+eXscpm5SvOmbK8UNf0Wv2D
	 0FlrdHJiVQElcxgkgwJgYAkMF1Mdmr4iZxpUgvahxhVsQH4Vy4O5faBPUSf+C12H3Vmrp
	 hC2i6f1rDLMQot2MbsdQ5dX0/tI0W2WfSEL7hmcGLLTqaHygJ17ecfgy+iIMJMUi6npzh
	 dO765EU7Z9JKW1xhffr48X7eJ345Uv00v5+WwN+zPPSaMRv6BXh8qtDQTkNjcHDNmwbFF
	 8Hn74x7DGeMljU83bkF2mSV+QkAU6UvEzdEDlo/5p8mnlMmXwDk+HBkpiel4BE3j06Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752551;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=PV9qclBovqfGQIJzoVmLbCS9HspYd2a8LDLG5GHsSBA=;
	b=2B1VYSiDQTT+rG0DpejRpJyXBDO/ATuW+lgFdIZFvQWPbFnBAgPq4Jp+BOnp6rk5IKvh
	 wr3Uf3b+AluhBpBrBc16qwRDdH1ZXuMGWp7lkrzV0MArI8kOfwry9kFtINTO5r0zIVrJT
	 ZRGqa0HWAlSqBU7XpBpGCC76UpvZL4mAqBbxs4mPxuftLo705eqyjtslOhuh1p55tmRGC
	 iyahFKoh0Wv4DUcr+C8JVeUD4x/snJlwjOH3qwKLpSS6MQ790Zxk4AfqYUqCEnVXWJUmf
	 Q6jm6DNvYNNHzIEOpvAmWPVEvF8qZjRw3vjwsgsYYClnXGM3jNi6/y9vY54HSFcFRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=lGX7dudC;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609EA606A32F
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 17:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=lGX7dudC
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id asvWxcki0AR1iazPqxe6lI; Tue, 08 Dec 2026 17:55:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azPqxC4JXZHbuazPqxNDv0; Tue, 08 Dec 2026 17:55:50 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1844a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=MvuuwTCpAAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10 a=rJZlOtsc8RcA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=PV9qclBovqfGQIJzoVmLbCS9HspYd2a8LDLG5GHsSBA=; b=lGX7dudCVGMwT4fzMm9011LsOx
	pH7jzd2yV0vDGiq1XkM2CLFPT54mg4NWOzXeMmTcoJgw2/8Tb8Q1yUDObCeGcn9latpnkwoCWunsF
	3y5t+3ChbJw1z2IdIZ664N8u3NGxfqXgx8phUkjIWx42yTWsysLp7DfUhDgRKdDAiq+uxH1Ms9X/G
	kz+8Vz7cfJvTvTDuH1GNjyn6Onfo0uLkIoi7CtsTQyLX30Omikmtuek5ogw/6GVYMKb87eiwCNGmq
	VASX+coG5kXCopIVWSkadkMuq4FBVOQUXkEx9Q4DvdtJxbTlu7zCvVME3DlVOh/l1F4ZmrsaOp3EN
	qZ7e+wqQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40884 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazPp-000000019cU-3M4t;
	Tue, 08 Dec 2026 23:25:49 +0530
Date: Tue, 8 Dec 2026 09:55:48 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: linux-hwmon@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, debjit.ghosh@hpe.com
Subject: Re: [PATCH v3 3/3] dt-bindings: trivial-devices: add maxim,max20754
 compatible
Message-ID: <454495ba-f75d-48ba-90e2-a68162fddd4d@roeck-us.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
 <20261202012744.2802478-4-dghosh@juniper.net>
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
In-Reply-To: <20261202012744.2802478-4-dghosh@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazPp-000000019cU-3M4t
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40884
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 33
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHmXq5bOdmkUbK76/nYzrm8/faCEmJ60VKe1bFbUw10d2B10uwqxnTEyLrr/PvV8jO4Kz397HR2RFZY4FeNPnq/uu6jQ0YDw7wHJyUcTX2jinK+hx44J
 VhCqewkYNldXLJtIGz6CipGwooZJoHWjQU3jWXgjBSEiXYcUnNO7mHOQVrHGjG69JFsqb1OuciiuOh4gv9u9ctZoWFwMXphvTeyl9LSdTU+Kd1QClIlFCVf+

On Tue, Dec 01, 2026 at 05:27:44PM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> Add maxim,max20754 compatible to documentation.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
