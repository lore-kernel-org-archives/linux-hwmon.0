Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999591;
	b=2zkBWRkeX/RHL3sxEeDHoYgs/tEnhC6HdqWhnpJIuuQLGo5Yq5wYvEVlX3NU/qrMBHqc
	 QYYdSfo316gazjbYLrTqrxZJ4rWr5/8bAfY6nuEZy985i8bXcWrZ20VAQ8TiQG3XUlj8G
	 Lyf8t0RFljEMDkMYkmkjnuvS5rNwlXWKt27aFpO7K8XuhXtHGlwnLEXD9GFWjt1ktd8qk
	 UaOAQk9bUoO/Jupw5NvP0knQT0Revej3/Y8t/CmhmYILSHorXPe/fObNCQ4y52pmkXggi
	 u6mRTaTolIHynhQrPZLnf9HXejWMiQh/cffcrX4qvPgvLuN6mNnVFKoupSfxZ6lkZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999591;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=1WnISUuBNDY42AAdsX9kcsjvNevIWU+EB6Sv11j8+rY=;
	b=uiqP5DixExKdAVC3iL8+rbhrRQN+PFTWuxzH5iOOFokYDbTQhG9JNBT0T191sba8+UEQ
	 +cC+caqF/ORG+LzuzAS/B1vSlPfn+5nfEJBLPYTW9XkKZj7uNiGI8Ykgzu3o86rl1cSzo
	 QV23/KzRda3UcyW/XdpnsnHuNoxxJ+wdWSJeoytmlDz4ShucaM9V3JxA2jQmFwxGgZN8V
	 Q23ZuQPAlBE94YglB1ISdhZSfXyeXQ2RjMqgXlqTTiNiSLdBUVkWCJsFQ0pN1oDyZxNaE
	 sBeZBACh0dLo3nTi0WkLObgGtxR2XykKjPrHX0VZTIxKYCLlokDN+3mZ9CF4FAE2AEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KJTETlZk;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E1E606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KJTETlZk
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id bxLBxk7tbyb4Yc1gMxNrXJ; Fri, 11 Dec 2026 14:33:10 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1gLxfKYbdTimc1gMxSvpW; Fri, 11 Dec 2026 14:33:10 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1c09a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=iHwBjlyiAAAA:8 a=0uyGxbwpAAAA:8 a=Ebc2icA7Rk94hy5yDVoA:9 a=CjuIK1q_8ugA:10
 a=uNSKXYNwxGiU6LD0JREI:22 a=hZY3xirRavLfAPdBY7Wt:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=1WnISUuBNDY42AAdsX9kcsjvNevIWU+EB6Sv11j8+rY=; b=KJTETlZkjUMSP2pfHOny1boogR
	EtAJNOyEIJqCo5yb3VepYIftvhPN4fBToUJO0A+tRFYD6CefVfJwsF8Oa1jJ3jUXf8nyefF7HTsba
	OV1oofvljgHBV50B1IiTf77aeGEozs8uzGqI/pCc1M70A3a+7dMCcxQLwTTvi4h5WtpWuz2dULct+
	F5HOuE3hZiFQF6v6jbWuN7ir//OLA7wtizN78ewhyZDwzZ27bufCjpVfSqUtkokD64TDlMX1ITGcG
	/5dxYRdbCvPbSqwLnrNY/qXg3quZWeeylLT/EJnPgFHVZjrpP+CpZoA2lD+o4bGQ9P4pfuBQzEAzT
	OUfIqXvw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38892 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1gL-00000001bZY-1gOz;
	Fri, 11 Dec 2026 20:03:09 +0530
Date: Fri, 11 Dec 2026 06:33:08 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Cryolitia PukNgae <cryolitia@uniontech.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Antheas Kapenekakis <lkml@antheas.dev>,
	Alexei Solcanu <alexei.solcanu@pm.me>,
	Pei Xiao <xiaopei01@kylinos.cn>,
	Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH 1/2] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Message-ID: <5336e4b9-dfcc-4499-83c7-83c7e3eae5fd@roeck-us.net>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
 <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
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
In-Reply-To: <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1gL-00000001bZY-1gOz
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38892
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 70
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIqUwtjweBU2VrzRBTmVaN2iSJn6O0FSuPQKkFKvEKyp1hiTSrsAH5YUGr/DjWyThqKYDpDFcvvuBFrk6mXaQBLYZVi9OfIHtj5FWnyd7RGDENhsN8ZZ
 tWuYeCFxRCqWj/Vz8syB+SKdwOJ8krFxNksiZ3wyW4hTE8DnLbgOeO7+uN3MSnJOsh/bV9tRHCGGvaY5qUZ8mZ+VNdGnqr4/aLYfsihVlHsMk4jBO8jEeVME

On Thu, Dec 10, 2026 at 03:18:41PM +0800, Cryolitia PukNgae wrote:
> From: Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> The GPD Duo board data is not listed in gpd_module_drvdata, so the
> gpd_fan_board parameter cannot select its quirk explicitly.
> 
> Add the missing entry.
> 
> Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
> Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
> Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>

Applied (and added Fixes: tag).

Thanks,
Guenter

> ---
>  drivers/hwmon/gpd-fan.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
> index 547d6d0bff54..ea9b51a053b6 100644
> --- a/drivers/hwmon/gpd-fan.c
> +++ b/drivers/hwmon/gpd-fan.c
> @@ -244,7 +244,8 @@ static const struct dmi_system_id dmi_table[] = {
>  };
>  
>  static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
> -	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, &gpd_mpc2_drvdata, NULL
> +	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
> +	&gpd_mpc2_drvdata, &gpd_duo_drvdata, NULL
>  };
>  
>  // Helper functions to handle EC read/write
