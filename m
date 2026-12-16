Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433615;
	b=isaJnv4+kuQQyFF77tinv+zjUt/Pdf1LtUVmXZH76wxdB8sC3euI7Nlf+ZuIUe57kilo
	 3DOjZwSWAFam12fWkOyPv8/aGsCtluhrlEDV75KCrOgLjtaUAWMjbPONoM0evIrNlmYro
	 R6exMijlq1vjaiq/hgjkZJfeXgoZd7FmKdGMvkx5DfzQw5NDwj6CVSHqEd2O4XliwnDh6
	 fgFizgz1TYNXlFT7CuyxXP0rPithPcAwTRXztVI7QQUXbfORwcPK5VMDMfl7xAaXS3E1b
	 iHUaDPY8BtV9jdmDjtRaUTYsIkAVXIX1TpfMW7XV+E+0ZZ+33AVbYUqs/wPA1EBKYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433615;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=CTTUc2x1JsqsnHKIkt/472zmfaa5Xur1ArvhU+iGLWY=;
	b=20u6YTnEK1x0vrcwnoeiZZaoVNF4+6eay24kYVE3WCn1VXzWBxLlfkK6vppGmXtjmRtq
	 7cVJvQ+0EUpFqveTh6vIUF19Q2y7LENCjUZFpQgYBu40k1z3gAEfJ9Qr62uBNufocYXq5
	 lnW6fL6LnIscrzSRGfL9XbpP1BmTms7koll4sdtScMWmnqshu/23QdAUi7sFdDNsbWfzS
	 aX2ErTYdNkpxH07ZiABWnPynyNpO+L6VKYDgPTrdW7q2ESBRHOUlgifHBH6LpHlu33peK
	 M7biyID77J/hjItaJbECK+E6qtGg3hHAVkku/VQNo4KVidhAfnEY24AsGQCSbcLlSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iEYS4tnB;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0126606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 15:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iEYS4tnB
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id dqUrxxfLr4vCDdqajxJ4Ne; Wed, 16 Dec 2026 15:06:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqaixU32YxnYNdqajxC2pb; Wed, 16 Dec 2026 15:06:53 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b22a90d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=vMY-VPF0FSZ9LkO5W-EA:9 a=CjuIK1q_8ugA:10 a=R3XVPLu_R2nidi3BEdrn:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=CTTUc2x1JsqsnHKIkt/472zmfaa5Xur1ArvhU+iGLWY=; b=iEYS4tnBriSd4hEfsJHHYtJ5yP
	LaUbI8i9flvFCZj057ntEIQrmm2t+zqsaOn6NKduZlfNhMsb1bmmZsbtA3wiQVY+yHAAtPCaPAsgN
	wTbr8cyhPgt5p2qLzWiyPzOatLiHgI4IqN7VVR0Lsw5sgoyZnvkYXBy55stBkvfNCOopuoQRDF1Y/
	XXX2ZWIDn6AZ5eDnh+wVvWdeTOEHvjP7m36mUiLM4MyCEqn1HJyn5UWxuBOic2wy80yGkDUyQl4Vw
	5dAcCh3LbXXba3kN5bPweEPIT73Trj1dHG+r/D5E+I20kvdteJ3F0SI2mLOJeNTV3TcycCKbnMLlk
	C4apAkrg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52834 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqah-00000002hpX-2l5p;
	Wed, 16 Dec 2026 20:36:51 +0530
Date: Wed, 16 Dec 2026 07:06:50 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Richard Ahlquist <rahlquist@gmail.com>
Cc: linux-hwmon@vger.kernel.org, savicaleksa83@gmail.com, me@jackdoan.com
Subject: Re: [PATCH] hwmon: (aquacomputer_d5next) Add support for D5 Next
 flow sensor
Message-ID: <5a9f9f4d-e860-4d74-b410-757b1831f982@roeck-us.net>
References: <CAEEz9T1UZWa_VW4zRkokV2V5qU752wjY9Dmaui=yZ1Hs-iDQYg@mail.gmail.com>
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
In-Reply-To: <CAEEz9T1UZWa_VW4zRkokV2V5qU752wjY9Dmaui=yZ1Hs-iDQYg@mail.gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqah-00000002hpX-2l5p
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52834
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBAwEUonSqjs5H3j8k5wSVglO2bIl6Dl41LhdYM+DhKrgywXCwHa9d6cOrjGPcpEwgaoiJ4cRbTaXYRkLB9N51aCVdF9+S68+9dJbMjOxhp/D8fLYPdE
 DRhJCc2BytnOyYXWQfYr6BR6jIp0IVV6VAKzuTUUdVJE9Jir17fukqrRkg6KlhphBRS1rXiJdKR+IUnxiMfFQkLx7uVBcZ8Fv1KZM654NmxucwxKMYsUmgAX

On Tue, Dec 15, 2026 at 10:39:55PM -0800, Richard Ahlquist wrote:
> The D5 Next pump can have a flow sensor connected to its fan header.
> Expose its flow speed reading as a fan input, in dL/h, consistent with
> the other Aquacomputer flow sensors supported by this driver.
> 
> Signed-off-by: sergiuszm <indivisus@gmail.com>

This will need a real name.

> Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>

Checkpatch says that the patch is corrupted:

ERROR: patch seems to be corrupt (line wrapped?)
#155: FILE: :878:
enum hwmon_sensor_types type, u3

and "git am" says:

error: patch fragment without header at line 7: @@ -331,7 +333,8 @@ static const char *const label_d5next_temp[] = {

Please fix and resubmit.

Thanks,
Guenter

> ---
>  Documentation/hwmon/aquacomputer_d5next.rst | 11 ++++++-----
>  drivers/hwmon/aquacomputer_d5next.c         |  8 +++++++-
>  2 files changed, 13 insertions(+), 6 deletions(-)
> 
>  #define D5NEXT_5V_VOLTAGE		0x39
> @@ -331,7 +333,8 @@ static const char *const label_d5next_temp[] = {
> 
>  static const char *const label_d5next_speeds[] = {
>  	"Pump speed",
> -	"Fan speed"
> +	"Fan speed",
> +	"Flow speed [dL/h]"
>  };
> 
>  static const char *const label_d5next_power[] = {
> @@ -876,6 +879,7 @@ static umode_t aqc_is_visible(const void *data,
> enum hwmon_sensor_types type, u3
>  			case aquaero:
>  			case octo:
>  			case quadro:
> +			case d5next:
>  			case highflow:
>  				/* Special case to support flow sensors */
>  				if (channel < priv->num_fans + priv->num_flow_sensors)
> @@ -1709,6 +1713,8 @@ static int aqc_probe(struct hid_device *hdev,
> const struct hid_device_id *id)
>  		priv->temp_sensor_start_offset = D5NEXT_COOLANT_TEMP;
>  		priv->num_virtual_temp_sensors = D5NEXT_NUM_VIRTUAL_SENSORS;
>  		priv->virtual_temp_sensor_start_offset = D5NEXT_VIRTUAL_SENSORS_START;
> +		priv->num_flow_sensors = D5NEXT_NUM_FLOW_SENSORS;
> +		priv->flow_sensors_start_offset = D5NEXT_FLOW_SENSOR_OFFSET;
>  		priv->temp_ctrl_offset = D5NEXT_TEMP_CTRL_OFFSET;
> 
>  		priv->buffer_size = D5NEXT_CTRL_REPORT_SIZE;
> 
> diff --git a/Documentation/hwmon/aquacomputer_d5next.rst
> b/Documentation/hwmon/aquacomputer_d5next.rst
> index ad8f85b..253d2a0 100644
> --- a/Documentation/hwmon/aquacomputer_d5next.rst
> +++ b/Documentation/hwmon/aquacomputer_d5next.rst
> @@ -34,11 +34,12 @@ speed (in RPM), power, voltage and current.
> Temperature offsets and fan speeds
>  can be controlled.
> 
>  For the D5 Next pump, available sensors are pump and fan speed, power, voltage
> -and current, as well as coolant temperature and eight virtual temp
> sensors. Also
> -available through debugfs are the serial number, firmware version and power-on
> -count. Attaching a fan to it is optional and allows it to be controlled using
> -temperature curves directly from the pump. If it's not connected, the
> fan-related
> -sensors will report zeroes.
> +and current, as well as coolant temperature and eight virtual temp sensors. A
> +flow sensor can be connected to the fan header, in which case its flow speed
> +reading is also available. Also available through debugfs are the
> serial number,
> +firmware version and power-on count. Attaching a fan to it is
> optional and allows
> +it to be controlled using temperature curves directly from the pump.
> If it's not
> +connected, the fan-related sensors will report zeroes.
> 
>  The pump can be configured either through software or via its physical
>  interface. Configuring the pump through this driver is not implemented, as it
> diff --git a/drivers/hwmon/aquacomputer_d5next.c
> b/drivers/hwmon/aquacomputer_d5next.c
> index a0f6a7e..e2e11d6 100644
> --- a/drivers/hwmon/aquacomputer_d5next.c
> +++ b/drivers/hwmon/aquacomputer_d5next.c
> @@ -158,11 +158,13 @@ static u16 aquaero_ctrl_fan_offsets[] = { 0x20c,
> 0x220, 0x234, 0x248 };
>  #define D5NEXT_NUM_FANS			2
>  #define D5NEXT_NUM_SENSORS		1
>  #define D5NEXT_NUM_VIRTUAL_SENSORS	8
> +#define D5NEXT_NUM_FLOW_SENSORS		1
>  #define D5NEXT_CTRL_REPORT_SIZE		0x329
> 
>  /* Sensor report offsets for the D5 Next pump */
>  #define D5NEXT_POWER_CYCLES		0x18
>  #define D5NEXT_COOLANT_TEMP		0x57
> +#define D5NEXT_FLOW_SENSOR_OFFSET	0x59
>  #define D5NEXT_PUMP_OFFSET		0x6c
>  #define D5NEXT_FAN_OFFSET		0x5f
