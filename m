Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997857;
	b=I6k1RzXbiW+bXcEmMVmlVDorSSNy+RN26tfFMzj26Ub4L2HdQyP7eImsI+AfVzRdSNjQ
	 o45l0cHN65HvQ1Fq82S6UjZDnbGKg5XOz+nKQNmZ3ppeI+KtKbUdHsJFxPA+u7tcooYAm
	 Wnz+KwpvzBdmW+r96ZYpT0qypmXJ5CHZSQ4Cjn2jYbwAYOWiCBCTlWYgiL+JSRkh9N8gY
	 fqSKOs+HDEGtvICHZO/5qIMv36oQTe6JYYdtw218RKELquzb9JHYtQo5NrlL1G26igGK4
	 Ux3fcw+93AaUcjTUT5IoeWmFv31ilkUwhGuA8cw7OiHZS5hdSSdkPlMKv1CN/Pw2WKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997857;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=2Mp9CoS7N5yRocaBNKNOUOwWOpjevd5oMP7ZD/z1jhA=;
	b=Hf9M5yAHR3zX+6IesVRaic21Y+N+LzceWA745nqbmYCIg+p6jlAwOxlT2NmGTnn7KngP
	 h2xMKRINNmj7RG2DN7HV3vJTvvAyPK540r026GcBFSRb3AM3SN5AZ8e6dTYaI8a1l9okV
	 imkm46y8LQtykSAH8eLxEmSUtif/TLrjle7It89/erGqyaxCeLxdGpuJUpKlOsHBrT8M5
	 pFwrEg+k7Y/8+ZM9f8205jvgXmcwMRVecf13IvXvK0oTRaNmEbVdjNDHBmXeDG14zSfxj
	 neNW2Srn5auuYOe5SvDlynXO4W08ul2mHzq7fawLdDCk8QeXnUmfvPPra5++EuEV3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gXNR0Dvw;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E22606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gXNR0Dvw
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id byIExkga0X1kwc1EOxIENv; Fri, 11 Dec 2026 14:04:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1EMxeZY6dTimc1EMxSFRi; Fri, 11 Dec 2026 14:04:15 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1c02e0
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=ZoDuo_cNrHnWpJJxd9wA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2Mp9CoS7N5yRocaBNKNOUOwWOpjevd5oMP7ZD/z1jhA=; b=gXNR0DvwU+gA1hE58NsyZXiHDD
	sU9sObPGt6J5aLHHr2PwcNTPOpoogOi9X9sYA0ftkTpwBcLnORqtKZMpj7a48RuwXpRF9t8MJE9+n
	3AvXzsfwairKGHzbnDhQlpaXJKPTxrdMI2YrSMvcg9YYH55crjnQ6uHQBLV6ARSVb0O2i7nmHo38E
	Sw8I9C+L0Jv7ho0nlZwmemEAl3OXgPVrHoc1XqUx1Vu7vIog/RFBLng+Xk24rkYEcZAnBEk5g19qN
	d3zEERvmVUzidkuWBsuKBNz1XUhnfidrLb3Fl4Xs24jIvykpziMac5FcTOwDrdIw3GWsGFQVU4akO
	re47KmUg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55628 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1EM-00000001FdH-1b86;
	Fri, 11 Dec 2026 19:34:14 +0530
Date: Fri, 11 Dec 2026 06:04:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Mario Nuevo <marionuevo@gmail.com>
Cc: eugene.shalygin@gmail.com, jdelvare@suse.com,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
Message-ID: <ecf753d2-8bb8-41f6-8735-aabf0c87f2e5@roeck-us.net>
References: <BC9B8557-1ABD-4CE9-804E-E437E1D12B9F@gmail.com>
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
In-Reply-To: <BC9B8557-1ABD-4CE9-804E-E437E1D12B9F@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1EM-00000001FdH-1b86
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:55628
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIaJz8w/4Sd0aQi6cnGuppdD5RoZ6CcjL7kEIsVsLzwOMz9FWjEUR9puHTwYt6M+VszveixafeoA7F8+Bl/qXOE7syCXpfmJYqJXqJR1Pfylk1Hkcx1v
 h6WR7j+ImndPhEm59IDDib+opgzbmoLnk0N6gqxp3RsPJemn3AMrebiqn5CDfFHRL8ZfeJTjmwgWlzxUTB2BgDmfUgHGqtgXNExkNaU/m4guRxSdwujzCs/5

On Thu, Dec 10, 2026 at 05:42:20PM +0000, Mario Nuevo wrote:
> Add DMI match for the ASUS ROG STRIX Z490-A GAMING motherboard, which
> uses the same sensor configuration as the already supported ROG STRIX
> Z490-F GAMING.
> 
> Tested on ROG STRIX Z490-A GAMING (T_Sensor, chipset, CPU, MB, VRM,
> CPU_OPT and VRM_HS).
> 
> Signed-off-by: Mario Nuevo <marionuevo@gmail.com>
> Reviewed-by: Eugene Shalygin <eugene.shalygin@gmail.com>

That patch is already in the mainline kernel. Why do you resubmit it ?

Guenter

> ---
> v2:
> - Reword commit message ("sensor configuration", drop out-of-tree mention).
> - Collect Reviewed-by from Eugene Shalygin.
> 
>  Documentation/hwmon/asus_ec_sensors.rst | 1 +
>  drivers/hwmon/asus-ec-sensors.c         | 2 ++
>  2 files changed, 3 insertions(+)
> 
> diff --git a/Documentation/hwmon/asus_ec_sensors.rst b/Documentation/hwmon/asus_ec_sensors.rst
> index 111111111111..222222222222 100644
> --- a/Documentation/hwmon/asus_ec_sensors.rst
> +++ b/Documentation/hwmon/asus_ec_sensors.rst
> @@ -54,6 +54,7 @@ Supported boards:
>   * ROG STRIX X870E-H GAMING WIFI7
>   * ROG STRIX Z390-E GAMING
>   * ROG STRIX Z390-F GAMING
> + * ROG STRIX Z490-A GAMING
>   * ROG STRIX Z490-F GAMING
>   * ROG STRIX Z690-A GAMING WIFI D4
>   * ROG STRIX Z690-E GAMING WIFI
> diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> index 111111111111..222222222222 100644
> --- a/drivers/hwmon/asus-ec-sensors.c
> +++ b/drivers/hwmon/asus-ec-sensors.c
> @@ -980,6 +980,8 @@ static const struct dmi_system_id dmi_table[] = {
>  					&board_info_strix_z390_f_gaming),
>  	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z390-F GAMING",
>  					&board_info_strix_z390_f_gaming),
> +	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z490-A GAMING",
> +					&board_info_strix_z490_f_gaming),
>  	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z490-F GAMING",
>  					&board_info_strix_z490_f_gaming),
>  	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX Z690-A GAMING WIFI D4",
