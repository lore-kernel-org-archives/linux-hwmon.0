Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318737;
	b=nBcqOWdLE9QkzFiFZamsRfSEXjEKmqx0hugpkJDtZqF8aTcl0TmH95sFIHuciawMp7LX
	 D2EC07qP+EWSBviYv0F9hZnRE/WfA38P1AvzT9NG2MMlJ8OtEVxCR5Z1TfV3ZaMCvahqT
	 5MLo+SD3WKDti14WD7cPDuPq5IH5Qjc3f1SkuNia5T352ydmIyErhixWIpc+T090DvaCT
	 eyOD5Wtf97UlCx6N1NyyjYj1LmV+217zXpfM3DUafkK6RnrfIpQenKxrzSrLTjtBW2sw/
	 ZJjSLwnzbQckJG6Unj7syd2la38vWwQFLsTKIRYtsxdLsv8sN+vszll7WrYUH0SY2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318737;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=7q+wXw9RhzYaExamXmBNFgDcw16R5kqv4YY7alAqL6E=;
	b=sFr32M1GgX4dX6lZej8XxvJ/aQEeYhmCVJM3cXKDP3wqpBGocfIlHXpYwbuBZlEajaBc
	 TnI9W7oASIXY66l8ESHZMB6KzMZaLFd7dDUpGObJhZZibBAsx9ezqDAfDeH5TEkuevRwo
	 xTzk36QdEqkJ8V9S0J7cmwNA1ZwAVneKBO1Gic5jkR9LuR8l/MxkRr36NXtmmUZz3B40q
	 oUx4riGZgZ6LLiOhvLEwsatfuQB7PKT2AL9ZsGkKMzm7bPcIU9pBvf+Z+ctNwewgmaj9v
	 2ocQApa8HxH0KUtTX4nxDl70FGHJa/QWdtXO5lLdEe/5B7FwIhS6bHutWBoFlrPZOog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Wiwl1nEG;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAEC606A32C
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 17:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CAEC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Wiwl1nEG
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id Z5hIxisO5RiNxZAYlxpPEg; Thu, 03 Dec 2026 17:25:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZAYkxhnTAxnYNZAYkxPv1P; Thu, 03 Dec 2026 17:25:30 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b11a60a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=IpJZQVW2AAAA:8 a=Gxq4-cum23vAu6cO2T8A:9 a=CjuIK1q_8ugA:10
 a=IawgGOuG5U0WyFbmm1f5:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=7q+wXw9RhzYaExamXmBNFgDcw16R5kqv4YY7alAqL6E=; b=Wiwl1nEGAtcXuww8NbZWziA0In
	NHzAzdlcIN+eoSkdHwEzufTTjb+8u4j18Prjk4MHFT8qmQe5STJZkqEJw0Hdc8cu1M1yUjQsFTiUm
	NTro+sVMySg1Go7Tau25rHQ///TBSnq/G4GP4vTbiYcs0VbLp6nZgtDYT97Hw5OYI58CB1TFWWQ+H
	Vcub66rMG4vu5CTAxxVK+RTll+RA70LDTMgVjb/EltTlk70XqARk+3nxR/0TtsDDzhRV/FM0LgWgK
	1gQVFNPdhhipqP5mdI1NkYckv4ZffRkSukGD1uuSVmr+FndazA5/8wDPWAa7klcSl59h7/vNSOvGD
	oQ4kUzoA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42838 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZAYj-00000004EFa-3F4X;
	Thu, 03 Dec 2026 22:55:29 +0530
Date: Thu, 3 Dec 2026 09:25:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Support Opensource <support.opensource@diasemi.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (da9052) Tie the tsiref regulator to the hwmon
 device
Message-ID: <12e3493c-a359-46ad-bb02-9b87b932c05c@roeck-us.net>
References: <20261203-s2p-lpr-hwmon-v2-1-8d808e44d20e@mbzuai.ac.ae>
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
In-Reply-To: <20261203-s2p-lpr-hwmon-v2-1-8d808e44d20e@mbzuai.ac.ae>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZAYj-00000004EFa-3F4X
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42838
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMRYltG8SSN7TxRgl8HxnlJo/qr/MkVgsa53op3KXMGssYpaHIjO6dB9AkNFtPIFLOwdYKPCuY3jzu79CtBCprt2GywrcZC7qws1l1ksjb95NIYfRlV2
 JaMzNa6LocfJxp8ByuLzEvXzStKgdRqIE8O8I0F4FFfwBtDVKsuqUzm5gd9P/kN3gipMZbuD4WWRT8ESYqgNpbCAYAVMv/wDqDw0FdMD3MgMPOUD+Jdw4hCm

On Thu, Dec 03, 2026 at 03:13:30PM +0400, Arina Kharlamova wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
> the parent MFD device, because the tsiref supply is described in the
> PMIC node. The reference and the enable then belong to the parent and
> are not dropped when the probe fails later or when the hwmon driver is
> unbound. Every new bind enables the regulator once more.
> 
> Look the regulator up on the parent, but enable it with the plain
> calls and disable and put it from a devm action of the hwmon device.
> 
> Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
> Cc: stable@vger.kernel.org
> Reviewed-by: David Lechner <dlechner@baylibre.com>
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Applied.

Thanks,
Guenter
