Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527353;
	b=KLtpYF2W1nQ5ADmChpxfx6GC2RMo7oaZRGGGFxcB5rQeXGaJlfay3z3fEpXbwq9oscw9
	 PPEQ6+ux9oz7/xayxKwBfm4jkYFDQssOJrTEDk+J/xlq0rHCiG21XFTAf4Vp9ZQ4WPUYD
	 3gFDTWrzNUVgbTieMA+hkhz0PuA0saAAsfbMcIEHTHfmBkbSSjJdBNlLKy8ErQVUoTj/L
	 3eNeKir3b+BpAaZXEwJKh4USlQd/aCSkskmfonxOZChkd9PD3/d5513F5WL9ogg/wP7LN
	 RPTUsZntDpQkTf/MvPVVDYjM80QdH+rUvzWBW1oDzjBSLO2B0pwDMGC3rBu9cikrG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527353;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=gVTUDdUl2yNO2ueKw+BIN2Zh+Zu2i4NDr8Lp0wMrHDA=;
	b=1l5HIFZAXsXZUO+Yee77DH4QTDVfsGloz7MdLOTirov8IggkRKXfVa8yeBDoKC2dtCVm
	 Ln5hG2PT36qxASqfv0WMgI2+w/H/Jx1T5HO7/KlDuVk1VVUALEMec8sy7vcHMdcS28XNo
	 7j6M55mcAyULFjlZHmy/yFaNmTjJxkuqRiMvW9QhoFqdE57ChfRmv8LO50adcWcYZFAMF
	 BZE4aMT36BwgbSn7sE8FgRAS0ZmB54WPwwLrfSeRj6OXY4RUn7UyIICyskKqicAGHdCNX
	 dlTTQxTF9tQhRHDAWmg/ZMnpACG0r4fB2+KVTB2cJ5t24W0hOqIO7DHW43FHEIhuNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=si9IlmXU;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8D7606A331
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA8D7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=si9IlmXU
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id eDDyx3oaZV16IeEydx8X5o; Thu, 17 Dec 2026 17:09:11 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eEycxvjG0dTimeEydxNQhZ; Thu, 17 Dec 2026 17:09:11 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b241737
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_jlGtV7tAAAA:8 a=39uPF9jdt1cQx_MWYlkA:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gVTUDdUl2yNO2ueKw+BIN2Zh+Zu2i4NDr8Lp0wMrHDA=; b=si9IlmXU2IuJf3S5O95VDV2rox
	zjGBiCqvgGIbgYEwfxmuzXROn9FZfSmILV6PeChc42CRjTtkaWXb2sK5GQT+TY5KTYmfmqCt0Lqxa
	PpuK52nZWNN7z3hjNtPVlshSLhEnbGbRsdGzAyaiqlUKRjs8xYPB11E98LRvE5t9m2WbIp1GLtNVU
	Len2s/rZrHiwASfTroTTgG9fibkBMnFzI/KFL2MKu73EYppmxY4AU6OkW+5c1yqHerp2GEt1SkISS
	1QZ+wpXy9GhYaFRWss8f/jFJ/utux0yJDS34TJ9RbnaA3Eov1rA1EkMVBBBi2dPEeYw1ZqVztQ4Zj
	/6Zf5FMA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50338 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeEyc-00000002opl-3FRb;
	Thu, 17 Dec 2026 22:39:10 +0530
Date: Thu, 17 Dec 2026 09:09:09 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2 2/3] hwmon: (nct6683) Register pwm attributes through
 the hwmon core
Message-ID: <2054bec5-610a-4a0d-a347-7a684edad48c@roeck-us.net>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
 <20261217074242.189824-3-killallthehumans@gmail.com>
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
In-Reply-To: <20261217074242.189824-3-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeEyc-00000002opl-3FRb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50338
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAiH2ro0X1hbSxmmM8kQKEi9k2OepcS1Zh5YmObvk08yuZrbGGLdYKf9n8TxIXvGtnInIh0pgxrapOl6Q/NnD4KsnXIwFMQAE8BmSS0jQWdPWdM44oi7
 ikei4SKKrb4aVATsDg0fZm+Dn18Trz5MzSIrBXRH8dOBAFVzbmdECF+JeJjpkytknmmeRD8q6rfigI7g4oaNljaJ8mH478EeND13q6EvvyT64k5eMhmpSMqi

On Thu, Dec 17, 2026 at 07:42:41AM +0000, Darren Horrocks wrote:
> Register pwmN, pwmN_enable and pwmN_auto_channels_temp as hwmon_pwm
> channels of the hwmon_device_register_with_info() API, so that only the
> fan curve points and the step times of the NCT6687D-R remain in the
> driver's extra attribute group.
> 
> These are the only attributes still created from the driver's sysfs
> templates, and they all use two indexes, so drop the templates with a
> single index.
> 
> The visibility rules are unchanged: pwmN is writable on channels with
> fan control and on Mitac boards, pwmN_enable only exists on channels
> with fan control, and pwmN_auto_channels_temp only exists on channels
> with a fan curve and is writable if its temperature source can be
> selected.
> 
> The remaining attribute group is only created if a channel has a fan
> curve, as all its attributes are hidden otherwise.
> 
> The hwmon core reports pwmN_auto_channels_temp as a long, so the driver
> only maps the first BITS_PER_LONG - 1 temperature channels, to keep the
> mask positive on 32-bit platforms. A source which selects a higher channel
> cannot be mapped, and reading the attribute fails with -ENODATA as for
> other such sources. This does not happen on real hardware, where
> temperatures and voltages share the 32 monitoring channels.
> 
> The attribute names, permissions and values do not change.
> 
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter
