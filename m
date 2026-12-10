Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929983;
	b=WjoryAiB8P+34el0q+lLVKjPlxyKbkiwXoquP77acwfi9xBs3ghFT76Vd4dXJ+6VgV3g
	 LTTI1sAF/jeTcCT2IPZldvWWqlBUN6wtUxO0y2aUrE1WYYRze2EGyy2cVks76654fE3Pc
	 9EQXa+6CWZYiBbQX1oDz2I4GLQlQugBM/bssKVI1o+Yi0AQPb2vdi1hK5Is+jmRfhavHx
	 rVLlu2ujGGyfLhB0/fys3UWUpZYYeaCevMr9UPkfb3d4jf883k8WbS2LEnt5eXC6GdURi
	 kFkr5FSRlOvn/EJkrm5cnDXG3bQNkkCYx0UPy2+4TQ2PmE6Q8lnMkJZv9Jpj6ELfNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929983;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=MrCzWCk6wkT98VZdP98ILdYvHIvrgo3DexQjwW4ERSM=;
	b=qBzQ5TGzKqRI65ahNCT6FipiQtNEXkv9w+Ee6zyvLIHEnghkidtAM67Vsg88Zaaa68hY
	 giJuNKiqbgrvOVtUZUPRTdNwEJuk4+NdOjhCnsYq+4KuFJqPkE/yHZGHF0A+aN6dAIKjC
	 N3SVT9r40Mv8Q5Y0UzsToovexOmaulWsOWr3GDE1kxfCnrpLSVEnNnKIjyKs5QUyKhfhA
	 OPelUSgI+GuXhSixc4Dskt44MzsTE/sig1gQOMChfA0qfl697MInRLoHvYNttsYfjvqY2
	 4Q7n8yZ3cesbUhbBKIGGIlQIJ6QVVpNifw4S9oyAKRnPYU/dvApihe6b2+KjYUdVICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BJuNUTYj;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83094606A325
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 19:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83094606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BJuNUTYj
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id beglxuELnOOJnbjZdxVxZt; Thu, 10 Dec 2026 19:13:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bjZcxP3jgqJ31bjZcxEkRg; Thu, 10 Dec 2026 19:13:00 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1af9bd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=KtC3Zy30AAAA:8 a=_jlGtV7tAAAA:8 a=MvuuwTCpAAAA:8 a=emuWYRsoNyjUUvvl0LcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ZiCp3jveahJobFVY1DVN:22
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=MrCzWCk6wkT98VZdP98ILdYvHIvrgo3DexQjwW4ERSM=; b=BJuNUTYjzv2n
	DYDmmPmikRGjdw6r2cAOvfLjunPNNe1hwLToFuJ4P+KBtngG/rS6SVYQhGK3B9hGnNkaKhQHXn9Zx
	HgWb5EkENZHqShQPOtAoVYrv/PZDOwp5Yzk+g64S95CbAN9BaAn7iw8sbd0tvaxgx4dG0rV+oX6kj
	IzYVhfHTfyd2KXHkL8cHhKVDGf3CGYXyvBESXtjTtClQEjypbMwmWbyTldH8hKkxRrOvjamrGyRUf
	btUWIe7Y5vsDowACaTlSa6RnDfRc2APnvaYt2mnf3RRFe6fjVWNa30GfXfp5V96bjk9Uq7Ud4Ervl
	JzNCKIsD/YBcqATM6NyoLw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54850 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbjZb-00000000VND-3lrd;
	Fri, 11 Dec 2026 00:42:59 +0530
Date: Thu, 10 Dec 2026 11:12:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: Rob Herring <robh@kernel.org>, Charles Hsu <ythsu0511@gmail.com>,
	"linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] hwmon: pmbus/mpq8785: Add support for MPS mpq8645
 device
Message-ID: <ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-3-dghosh@juniper.net>
 <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
 <FDB3E422-F9BD-410B-9594-1E8307B3A94B@juniper.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <FDB3E422-F9BD-410B-9594-1E8307B3A94B@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbjZb-00000000VND-3lrd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54850
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBw0CIwti9WnDg22syqFkTVhZ28NzffnulSYmL5lk9Ia6Tn+fmEFaJOGnx/xkLyslIUefTro0Yw5OTS/cnVmR6Knxu9IYptqAyYK1zi1+wQLJXVMGMTK
 JgbgaFs0ok+XdEc1Csu0uiQM6ObugvnnfHfD6WAD3KJz8HiqKbINy+tDmcX7/BplsNPISKEBq10WoUbWEFz3RgcXoYq6a7x2i1oz7RlPo6OQemB2sjUFJ1vG

On Thu, Dec 10, 2026 at 05:22:11PM +0000, Debjit Ghosh wrote:
> Hi Guenter,
> 
> 
> > On Dec 9, 2026, at 5:15 PM, Guenter Roeck <linux@roeck-us.net> wrote:
> > 
> > Hi Debjit,
> > 
> > On 12/9/26 16:41, Debjit Ghosh wrote:
> >> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> >> MPS MPQ8645 is a fully integrated, high-frequency, synchronous buck
> >> converter and offers a very compact solution that achieves up to 30A of
> >> output current per phase. The 'P' variant is PMBus (1.3) complaint.
> >> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> > 
> > I have another patch pending for the same driver, adding support for MPQ8746.
> > It essentially claims (or at least suggests) that scaling of various limit
> > attributes for mpq8785 is wrong.
> > 
> > https://patchwork.kernel.org/project/linux-hwmon/patch/20261209033636.1481658-2-wenswang@yeah.net/  
> > Assuming (hoping) you have datasheets, can you take a look ?
> 
> Unfortunately, I don't have mpq8746 datasheet and it's also not publicly
> available.
> 
> However, I did review the existing mpq8785 (and mpq8746 claims to have similar
> functionality) and the scaling factor mentioned in the patch seems to be correct
> - per mpq8785 spec, scaling of PMBUS_VIN_OV_XXX is calculated to be 8 (200/25)
> and PMBUS_IOUT_OC_XXX is 16 (1000/62.5).
> 
> If the submitter is able to share mpq8746 datasheet, I can take a look.
> 
I was primarily trying to understand if mpq8785 needs a fix.

How about MPQ8645 ?

Thanks,
Guenter


> 
> Regards,
> —Debjit
> 
> 
> > 
> > Thanks,
> > Guenter
> > 
> >> ---
> >> Changes in v2:
> >> - no change
> >>  Documentation/hwmon/mpq8785.rst | 7 +++++++
> >>  drivers/hwmon/pmbus/Kconfig     | 5 +++--
> >>  drivers/hwmon/pmbus/mpq8785.c   | 6 +++++-
> >>  3 files changed, 15 insertions(+), 3 deletions(-)
> >> diff --git a/Documentation/hwmon/mpq8785.rst b/Documentation/hwmon/mpq8785.rst
> >> index 198d5dfd7c30..cab1c005d578 100644
> >> --- a/Documentation/hwmon/mpq8785.rst
> >> +++ b/Documentation/hwmon/mpq8785.rst
> >> @@ -7,6 +7,7 @@ Supported chips:
> >>      * MPS MPM3695 family
> >>    * MPS MPM82504
> >> +  * MPS MPQ8645P
> >>    * MPS MPQ8785
> >>        Prefix: 'mpq8785'
> >> @@ -32,6 +33,12 @@ The device can also operate in parallel with the MPM3695-100 and additional
> >>  MPM82504 devices to provide a higher output current. The MPM82504 operates
> >>  at high efficiency across a wide load range.
> >>  +The MPQ8645P is a fully integrated, PMBus-compatible, high-frequency, synchronous
> >> +buck converter. The MPQ8645P offers a very compact solution that achieves up to
> >> +30A of output current per phase, with excellent load and line regulation over a
> >> +wide input supply range. The MPQ8645P operates at high efficiency over a wide
> >> +output current load range.
> >> +
> >>  The MPQ8785 is a fully integrated, PMBus-compatible, high-frequency, synchronous
> >>  buck converter. The MPQ8785 offers a very compact solution that achieves up to
> >>  40A output current per phase, with excellent load and line regulation over a
> >> diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
> >> index 0f160593a1b3..206afdc24cf2 100644
> >> --- a/drivers/hwmon/pmbus/Kconfig
> >> +++ b/drivers/hwmon/pmbus/Kconfig
> >> @@ -651,10 +651,11 @@ config SENSORS_MPQ82D00
> >>    be called mpq82d00.
> >>    config SENSORS_MPQ8785
> >> - tristate "MPS MPQ8785"
> >> + tristate "MPS MPQ8785 and compatibles"
> >>   help
> >>    If you say yes here you get hardware monitoring functionality support
> >> -  for power management IC MPS MPQ8785.
> >> +  for power management IC MPS MPM3695, MPM3695-25, MPM82504, MPQ8645P
> >> +  and MPQ8785.
> >>      This driver can also be built as a module. If so, the module will
> >>    be called mpq8785.
> >> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> >> index bbde55028290..6fdeb1d1be60 100644
> >> --- a/drivers/hwmon/pmbus/mpq8785.c
> >> +++ b/drivers/hwmon/pmbus/mpq8785.c
> >> @@ -12,12 +12,13 @@
> >>    #define MPM82504_READ_TEMPERATURE_1_SIGN_POS 9
> >>  -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> >> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8645p, mpq8785 };
> >>    static u16 voltage_scale_loop_max_val[] = {
> >>   [mpm3695] = GENMASK(9, 0),
> >>   [mpm3695_25] = GENMASK(11, 0),
> >>   [mpm82504] = GENMASK(9, 0),
> >> + [mpq8645p] = GENMASK(9, 0),
> >>   [mpq8785] = GENMASK(10, 0),
> >>  };
> >>  @@ -113,6 +114,7 @@ static const struct i2c_device_id mpq8785_id[] = {
> >>   { .name = "mpm3695", .driver_data = mpm3695 },
> >>   { .name = "mpm3695-25", .driver_data = mpm3695_25 },
> >>   { .name = "mpm82504", .driver_data = mpm82504 },
> >> + { .name = "mpq8645p", .driver_data = mpq8645p },
> >>   { .name = "mpq8785", .driver_data = mpq8785 },
> >>   { }
> >>  };
> >> @@ -122,6 +124,7 @@ static const struct of_device_id __maybe_unused mpq8785_of_match[] = {
> >>   { .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
> >>   { .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
> >>   { .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
> >> + { .compatible = "mps,mpq8645p", .data = (void *)mpq8645p },
> >>   { .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
> >>   {}
> >>  };
> >> @@ -148,6 +151,7 @@ static int mpq8785_probe(struct i2c_client *client)
> >>   case mpm3695:
> >>   case mpm3695_25:
> >>   case mpm82504:
> >> + case mpq8645p:
> >>   info->format[PSC_VOLTAGE_OUT] = direct;
> >>   info->m[PSC_VOLTAGE_OUT] = 8;
> >>   info->b[PSC_VOLTAGE_OUT] = 0;
> > 
> 
