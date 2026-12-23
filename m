Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990561;
	b=v1fLezcZBR0qkKrJ/xMOnpJwlp3ZX7tv828Q/HW71P79eDEG2KrCsod8kh3xKAfKCTLj
	 5Tj6hObpVYK223ZWS5696PqcCZCMOHGzEuZuJuYAQxcbpu9y0BQnh0tIN+75Jz+Q7fuuK
	 R9OQbsbA+rYManerIqo7rZZp8yybPDI2Mrjz3Yk3UMXeUyV6BSt4ckpBMEo664ayAwaZW
	 pQRIQuK/kiOmCJ97gHfGWYDrqd6pnGQf9kD4o3wR0crYgP3RfSAwpSynTyVZSVFNruLrU
	 3OCIYIlHD4HXRj1c6k/q8mToyDVYBjOqvoWQ5TV8NGImiEohnAzH3FJbCFQ0V4ThOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990561;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pzd/O+v79qc7zabs3Uabp/b6iZaEUdWlkzu/TNwXTB8=;
	b=DDdUQW3/I1vqLAY2LIrivjj1BMFDayXFVMDzj9nUrmws4ErqXjccQgDqjq1jxBl2tmOA
	 amI/YIBiMqu8FUTSoJ7t1DfoZKgudJAlV+H6R4PbsF51QNPEt0PcvTS8kmwYAqoLtjH9F
	 1JQ1mwVMvDoDKYkZ+Sl5NL/8s4byYv2jqPiC+ha0a6SFHmMgamyJZmhogeZJK2SVQz500
	 1U+D1TT/pgdPi+U5emVtNvhjbR5JvdlhfG9IDmX4prRMJYuQb7znJodhmjiFZM6Nh/0Xg
	 54DomiIfTD4Myvy0NJ0+0WkNsO8L0QwKZFmtdmPIa3VQeUdsk0vPQHKHQpIl8oCLJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=C6wnPW8n;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937DE606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 01:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=C6wnPW8n
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id g7raxXMEQyb4YgBTkxrlTu; Wed, 23 Dec 2026 01:49:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id gBTjxlNnjXduOgBTjxlq6Z; Wed, 23 Dec 2026 01:49:19 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b2b289f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=TiZfV4b72168a4zARJIA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pzd/O+v79qc7zabs3Uabp/b6iZaEUdWlkzu/TNwXTB8=; b=C6wnPW8nl+9McDIiCb1NIP7The
	eGHPGGxUNl/AsiGs8GY5Ply3ljdwJ5ysQO3hbhXPONGfnVKTsDhmD1OqVWnRHtiDsY2md2el8jYTb
	+lSEco0a6g6P5hMw/FYO7RxouoB9bGAJIBpQg1vWcCaN9JAOKVHEMKrV8Bk1I0/U92dfpJwxSSCp5
	SIGI8jrSFYZCc1fBvvpEFOKi/DDT8ElixtQI2n4kWVGu0AjyAjJ0fPE292LtuzrYhdYUzQuw5azb9
	h2b/DWUrsj4mLFjeiI+g+IeJqJ3/xlz9KfUtR7ghpBMZc+OMU6JZvb/EKjujnBgkbyi3iK8pwWugR
	vky3XKFA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56158 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xgBTj-00000002Je6-0k02;
	Wed, 23 Dec 2026 07:19:19 +0530
Date: Tue, 22 Dec 2026 17:49:18 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 12/14] hwmon: (tc74) Register temperature sensor with the
 thermal subsystem
Message-ID: <74175872-0321-4f47-a77d-29750c399f20@roeck-us.net>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
 <5be78cd0-d4ab-4360-b051-6dd35fad0240@roeck-us.net>
 <20261222221228.3225186-1-killallthehumans@gmail.com>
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
In-Reply-To: <20261222221228.3225186-1-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xgBTj-00000002Je6-0k02
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56158
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfD6oruAtC/czfz+3Q6p4xugN7ZJqeWY0Cc1gmb0+x332LS7NoRmIQSqTXMsr22WdA04jf/fi7l5CJS14ANotMqF1d+4UaztKBzqQ7kS/RurvQDqA04Tz
 woQl2GpK0b91SGdU27OyMWd9POK17wwt0AHj/XO7Zf6wm5VIjfoS3HBx5988GKueocIWgQovAHNwHMigeVDbktIq+WVrEIjika1FB2nsiiqUdrnhJszfaAIM

On Tue, Dec 22, 2026 at 10:12:28PM +0000, Darren Horrocks wrote:
> Hi Guenter,
> 
> > I have been thinking about making this more generic, by checking for
> > a #thermal-sensor-cells property in the device node. This way drivers
> > would no longer need HWMON_C_REGISTER_TZ in the first place.
> >
> > I plan to apply the rest of the series (unless I find problems with them),
> > but hold off on HWMON_C_REGISTER_TZ patches for the time being.
> 
> That makes sense, feel free to drop 12-14.
> 
> The hih6130 and shtc1 bindings don't currently allow that property though.
> I'm happy to send binding patches for those if that would help, and to test
> the core change.

Technically that would make sense, but in reality it can be done if and
when someone actually needs to use those bindings, and without hardware and
system using devicetree for configuration you won't be able to test it
anyway. It would also be needed for _all_ hardware monitoring drivers
using the with_info API, so it should probably be added to
Documentation/devicetree/bindings/hwmon/hwmon-common.yaml. We'll have to
ask devicetree maintainers how to handle this. Also, the upcoming
hwmon->iio bridge will have similar requirements, so we'll need a common
soution for both.

I'll see if I can test the code with some chips with qemu support.

Thanks,
Guenter
