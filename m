Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096138;
	b=InG4YvdSddQA8KupnWrBMuf8X6ydr+YVIP6KBu4k/XxZyMNC8xd7Dm7T0nsDY4R+MnOM
	 DlDI1Q0aUGAPNYTa2cCuuzoE75EVLvxcALe0nN3eFPh09QITV5bW4BaAbGU9x7fZrYW66
	 vxt2Nk3jl65q/WxGJm8G7l4TVAMzcW3we/BFAdjf6rPb60LtFzqjny8kOb7t66OE+wajG
	 10srTZ/EklZ9xEA5cy0IO9wSkl9614+zoIGKcg4OAMwPGUciqUVD8xMXgnrUMtl4jibQ5
	 HzZiAmpD+ssees0Xp2E6GGiGdEONXEEo+qDqmYN+lzyWfo/MDlD3Gk/yEpkEkbk7udw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096138;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=DLKtCkXocQAD4AQHywTNWsw1kf2wdbUbCEmUmXy17eA=;
	b=3+5xm8R4WaNnp08KW1Nb+N6+RZ05kV+nHtZoNu1N2Ut4KGfpgmjePEdGj5XYOqURgt0H
	 ajt2Br3YSPt0enkOESBb3Of5rK4Btb93yx/0gC1UQCf3z4UsK5RrrnG7IKYBcb8BsTj6v
	 VWIMvoN+Lsof5AQ2AlIKnkaq6mYflPU+wAFzFINrhvVwDq+acCApHwtQFhW729e7VsPNb
	 KW75hrZOJc7KVJ9b/+53DV4euMKJZXaD9/QjL/srEXG3/jXLlIT48+OuD4HIVqzG9nHbd
	 H2QMikgPn4s1rbh8DEcx8cQAwp/1kmp0w7vPB23i+Pz8BwiFKzPNUSeSRkwY9G6cRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vZbiDYFV;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ED5606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51ED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vZbiDYFV
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id c4udxmyqsX1kwcQnZxQNSP; Sat, 12 Dec 2026 17:22:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQnZxqsgCZHbucQnZxYjPZ; Sat, 12 Dec 2026 17:22:17 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1d82c9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=2pFeM1Adeg5BQY5Tx1sA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DLKtCkXocQAD4AQHywTNWsw1kf2wdbUbCEmUmXy17eA=; b=vZbiDYFVNJIFBdW/KU/vxIFzlP
	JXeRQkkVfp77W1xyGF4ASdXAUfrjwH8XbPet/VLKw04cchXYrtaZf7zumZrgEf/0G2GKKw+3rRc0A
	Fmjj/IvdykzJybG7i7gMXQQjKHuuov2EONd5PcFrVY5OGA8/6oIkw7OrB+uROlrRRTmW30vThZRrV
	05kX6e+l67x9uxry63uVEJvsxaNTk/tEytw9OfshhQDTBiUc1w9M22nQVp2fnmHVNjWP4xMkyl0sd
	mcyna+ySZgvHxvZGqodAfyJiM/VZwxMKbLMtyWDuBnd8cvjF8N/H6z0c0iF6dmxoFlg0CdpvShJ0N
	QqNgeK+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60512 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQnZ-00000001GmM-0glY;
	Sat, 12 Dec 2026 22:52:17 +0530
Date: Sat, 12 Dec 2026 09:22:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: clabbe.montjoie@gmail.com, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in
 fan_show()
Message-ID: <a2025198-e253-4c19-a218-ba0bafe28b9a@roeck-us.net>
References: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQnZ-00000001GmM-0glY
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60512
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 34
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIDflH39NwxbJ+Mj2P3K7Ljj4nklOv3/Qtk/KyviACXYQVwtKlEtLYOJ45qfli0uphbMMoLDFHsrDjz9HPg72e6WFjbIwkd1+L8E2AL4UYXheU3jM9E9
 PtVvHIlzUttNhXpHchLJOtX7eP9YW0TZXZC6tzlRIGNzyPr3isrG8ppnAidcc4g3ewuE78IXaOrgHR5X4FZYRXREM6ewfJRARGYiKuP62hoyzfuy9x5P5AmD

On Sat, Dec 12, 2026 at 01:57:51AM +0530, Ayush Kumar wrote:
> fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
> which fan_show() uses for data->fan[], a 4-entry array, and also for
> data->fan_div[], which has 2 entries and is the last member of
> struct adm1029_data. Every read of fan1_min or fan2_min with a fan
> reading other than 0 or 255 reads past the end of the driver's data:
> 
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
>   index 2 is out of range for type 'u8 [2]'
> 
> and computes the minimum with whatever follows the struct as its
> divisor.
> 
> The minimums use the divisor of their fan: take fan_div[] modulo its
> size.
> 
> Found by running the driver against random register contents with
> UBSAN enabled.
> 
> Tested with the same change on Linux 6.8 against a simulated chip, with
> and without it: UBSAN stays quiet and both minimums are read back. Not
> tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Applied.

Thanks,
Guenter
