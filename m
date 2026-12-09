Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844313;
	b=DykKYg555+bOYbS9FRvuBsRqGZeFOVClmEjEA6DYlQdBeP4DXCRSNAF/qgsIF+N3qWjw
	 w7GofECUlbBWjYtnyXNtnUNltzv+I9QCGZJaPhQNrkJGepTTmbOqaJ6XTBsrBabLku9u6
	 tzIjTIdLideE7a8/EEqyy6PNJOHENaf0rxWOhTXXAWi646uPiN9+075r9RTnJjcZbzvOy
	 83wKWWaCX8MDVP3zTJ9IScLkAzNtdTHXgZbvYUGY1BQwFJ3ICmoe30Z8wBtWAcXgdJGnu
	 9TOzEfu8FTsSZgdXNhrXaPl9WFEtbKkKzZYquq1r5OtgEDXB/1o+OfjzkGLV7YKZycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844313;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=N/Tzhl8Idp20XXvnjHeKbkhPCgjLHDOWf9DfhN9xKn0=;
	b=xZeUiMnnM8IoCJHjiT4zN9a3h1phU/aUzNxU80QjE1jMVBH+zgsWslGkH6hLTUfpXKjk
	 7+rdDRY9Ly52Q0OdDWK34cWhRD8+EiaRy/Kn1LQr44UfejbOMoriVuXbkbeIBjChusDgY
	 Gr6lD+x9yueQU2ZW7SmgqDS1sJwG2XRm9MDEuckUAadARSTz1wWe/7VVUOtnPyKBNx2ip
	 WFCXU4Vub+u2x0sj3x7p/cvoNosZ9XhEQ/xng55zsHK5Se8N5wtD1LoFFDSouaiX8Ukbm
	 gL1HsPmD1Fw8s3BkNMZFELSY/hpeBEVOBRmg7EB/WdLtTQ8pj7r3kMXFZ88NHSLG82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gVc6xwHI;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A577606A325
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 19:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A577606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gVc6xwHI
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id bMtcxkCd2AR1ibNHsxp3UL; Wed, 09 Dec 2026 19:25:13 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bNHsxtKEYZHbubNHsx0OiM; Wed, 09 Dec 2026 19:25:12 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b19ab18
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=KtC3Zy30AAAA:8
 a=KWUQOEbCtF-IM2kMCzAA:9 a=CjuIK1q_8ugA:10 a=ZiCp3jveahJobFVY1DVN:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=N/Tzhl8Idp20XXvnjHeKbkhPCgjLHDOWf9DfhN9xKn0=; b=gVc6xwHIoEs255+yPRPtRK/gSc
	LFipqF2y62WUH1ikGmIWBC0kO/NggMuoKQNl4bIk27teh5NSRqkToKcTtVR9vlvRcsiX/Cnd/HFma
	oy6c7o4jBsGQKXNdPwZpTqVswK4jh/VPUJcjYXgHt+8UHxqD1etw8/rSd8Qy+f2z0cDIOpnyzr9Qw
	HMzhknvm/ieEimN4+nGYqErNfIYIiJM8BXGQ93Vd45ajem+xcmZtzak7qz5xRHPyh4HeuMMX2f1Pg
	g8Dbs4k95LiQhYKLLD2IxfhUWe65TBepxMQOYD63kHU6i0FF/sRBqpb0CahJ1XaepGpLtooS004a7
	+YEt6YTA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56664 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbNHr-00000000tib-2gtv;
	Thu, 10 Dec 2026 00:55:11 +0530
Date: Wed, 9 Dec 2026 11:25:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: wenswang@yeah.net
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	vjardin@free.fr, carl.lee@amd.com, ythsu0511@gmail.com,
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Message-ID: <a2c74d74-c198-46d1-8da9-7e99f8095aeb@roeck-us.net>
References: <20261209033521.1481417-1-wenswang@yeah.net>
 <20261209033636.1481658-1-wenswang@yeah.net>
 <20261209033636.1481658-2-wenswang@yeah.net>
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
In-Reply-To: <20261209033636.1481658-2-wenswang@yeah.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbNHr-00000000tib-2gtv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56664
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 18
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKhbF4L+nt8TFc345eaGZ6zyS8Wa90Z/QGgzQ4Jcg8RrQOfHsZHx8ptyDajuXPE+K2njeQmtRCzcCPRp1nP47PR6RUK46I0ARFWK34QTSQ0n/rVXS5Zx
 2/SP2CtE+rO9fiBwWYrQnQCj03eTUTHxXvWwuaJDGgPrgmVDi9QiqtmVvBcmeDPnmOvWPP//18Y0/r7WBliEQPSswMEY3fak0fDaQVAkjyst2XFxp7vs4wKq

On Wed, Dec 09, 2026 at 11:36:36AM +0800, wenswang@yeah.net wrote:
> From: Wensheng Wang <wenswang@yeah.net>
> 
> The mpq8746 has same pmbus register with mpq8785, so adding
> support for mpq8746 in mpq8785.c.
> 
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>
> ---
> v1 -> v2:
> 	add support for mpq8746 in mpq8785.c
> 
>  drivers/hwmon/pmbus/mpq8785.c | 85 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 84 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290..db07b1ae9471 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c
> @@ -12,13 +12,17 @@
>  
>  #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
>  
> -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> +#define MPQ8785_VIN_OV_UNIT	8
> +#define MPQ8785_IOUT_OC_UNIT	16
> +
> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785, mpq8746 };

Additional comment: Please keep alphabetic order (mpq8746 should come first).

Thanks,
Guenter
