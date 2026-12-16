Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432385;
	b=jTZbVm/I6NmBPtn3+ZaDCoP7pV4FBVfy44cM6XtMcngVkp6nRwYkRV23TL912IU7gNcp
	 /4jKNWmjAQx/9ZQub7wBw4YTwibPXIxFZocsRunRMQ4ZHmjcPz4dXBR54gDU+RSIq/VqV
	 rnq8pXJyeTq46b6kQ2C45b/JJ3PvlHgTBrYGu/noith82+A6+5q6F7DUZqV5YL/o4JwMI
	 b81zG6Tbb+XdWJ22r9inBxBbyvITo6/hidt5PKRNwWm4rH0Cho4QnucMB1vntBo18rViR
	 ICXd0shQkVvuCX03l9skSwA9EEqEvY//RkJ8dyGKId337LYG+DldmoYrZg/fDbaI0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432385;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=L0Gl0PTKbmvH0DZJSiM5+SOUWUDr51KYSH7RAeOuUz4=;
	b=bSHYQXLVWldGKhkKvkZK6W7RkYyhjOWW9ShYuPJiilH6BV8I2pHaT58rQrS/no9077rY
	 Vw23OMChL0D2KtrLAhsSH0+GtbTMr7daZwkNKXocfnsHL0VtozSxwBac8KmJXSuljAFxd
	 xL9A9VG7MVBLK6asx/iwkkMeyM5wAk1xMbFQxtcNpfUPY6um7Jaf3mLopdJEKCg3r4P9h
	 LpinIT680fy/cvZ/vIxKFbMpyuEHpb/552g5El+hOzwoPUPH7PJzLxfJ7+fVzlOeiBeqt
	 jgi5PQ4UnXigeptEn1Cb7rwy267oBXoFxmXiANrz/n0xYqj9TKiz/Mx98lwAdKznSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=zs26lLVe;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B0B606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=zs26lLVe
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id dpbDxweopVK9UdqGvx4bGv; Wed, 16 Dec 2026 14:46:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqGuxTTLQxnYNdqGuxBWsf; Wed, 16 Dec 2026 14:46:24 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b22a440
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8k6WQxmsAAAA:8
 a=kMi7Z5mUctCUiNTCujMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=L0Gl0PTKbmvH0DZJSiM5+SOUWUDr51KYSH7RAeOuUz4=; b=zs26lLVevtVOe/dLZXEWtdJ3gQ
	Hko63ZZ4sbSkzFPTE6NXXO3ym2GEdujWCeoW98Y3uPSwVpA0jqipGu3C9c8u6B9BGYEvDCGe4GxPr
	W660fhb2sFejWYDbigWP0G5sbLYFQxFGRLJAtLvmPiApe1Vgi3lRFjcJC9LK2ZmtWMIWHlPcRSBOB
	y+UeRpw5y4pXNzFm8jV8Z8zx60S+P0P9FimWRMcdHzqW4NJ8urbBt9cEeVD5+vYKStZDf44F9AZFv
	ibNBFGK//W0fBVeEcCcK5YVdK7+cd7acT59MPG79bJeU5nj+0eAqlkx2cZp+tvdYAc3JfFvqq6qD7
	kiWwenKQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54056 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqGt-00000002WvO-1PmW;
	Wed, 16 Dec 2026 20:16:23 +0530
Date: Wed, 16 Dec 2026 06:46:22 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jiqi Li <lijq9@lenovo.com>
Cc: linux-hwmon@vger.kernel.org, jdelvare@suse.com
Subject: Re: [PATCH v2 1/2] hwmon: (lenovo-shm-sensors) Add support for the
 NCT6692D
Message-ID: <15fa4048-9fb1-4e20-ab47-fec2471412ed@roeck-us.net>
References: <20261216082059.61796-1-lijq9@lenovo.com>
 <20261216082059.61796-2-lijq9@lenovo.com>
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
In-Reply-To: <20261216082059.61796-2-lijq9@lenovo.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqGt-00000002WvO-1PmW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 32
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNL8gDalUvz9RcRBvOGMa0P/aAx822c/SijOA0wZyGnKPaG8PUdxVLytNWLxbN2bECbPf5x3hLlUiV2U9PyHqPyrppW7iJGTBUZIUUE2A+91TWYqV3Ad
 09Wysakf8cS7IK+FR4yPRotUc9Uf0GKMnSucgxVQq8s8qAcYlahjiw8rBKVJaFPoORbZ7Nsmyd9/MHmPnwHHbaXxuKA7ylvK9jdQg3H/ozSi6i1S3ZB20Kzi

On Wed, Dec 16, 2026 at 04:20:58PM +0800, Jiqi Li wrote:
> The NCT6692D is the embedded controller on the ThinkStation P3 Tower
> (13th generation Core, board 1064). It uses the same shared-memory
> window mechanism as the NCT6801D and lays the sensor data out at the
> same offsets: temperatures from 0x24 to 0x32, and ten fan tachometers
> starting at 0x50, two bytes each, big endian. It still gets a layout of
> its own, because only part of the channel mapping is documented for this
> board.
> 
> On that machine the sensors are in the window at 0xfe0b0200; the other
> enabled windows hold no plausible data and are skipped by the content
> check. Under load the channel at 0x30 follows the CPU, going from 38 to
> 89 C while the ACPI TCPU zone goes from 38 to 92 C, and the channel at
> 0x32 stays flat at 35 C. Two fan channels ramp from 788 to 2508 RPM in
> the same interval.
> 
> The firmware describes part of the window:
> 
> 	OperationRegion (DTGT, SystemMemory, 0xFE0B0220, 0x40)
> 	Field (DTGT, AnyAcc, NoLock, Preserve)
> 	{
> 		Offset (0x06), SYST, 16,
> 		Offset (0x10), CPUT, 8,
> 		Offset (0x12), PCHT, 8,
> 	}
> 
> DTGT starts at the window plus 0x20, so those fields are the channels at
> 0x26, 0x30 and 0x32, and they are named after them. The remaining
> temperatures and the fan channels are not described anywhere, so those
> are exposed by number. Board 106f, the Core Ultra based second
> generation of this machine, keeps the plain LENOVO_SHM_P3TWR entry; the
> new one is LENOVO_SHM_P3TWR_G1 to tell the two apart.
> 
> The DSDT also provides WMI1.WQD1..WQD5, which read the same bytes under
> the MWMI mutex, gated by FAAS bit 3. That bit is clear on the tested
> machine, so the driver binds and both access paths stay apart.
> 
> While at it, drop the comments that described the NCT6801D as the only
> controller and the 106f layout as the only one known to be correct.
> 
> Signed-off-by: Jiqi Li <lijq9@lenovo.com>

Applied.

Thanks,
Guenter
