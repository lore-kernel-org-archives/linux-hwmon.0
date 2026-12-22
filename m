Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977319;
	b=3Ts3MImLxOhimRn+LTrRmIZufmsNKgQcwubtYAdGzURgJXgGvS0VQC0zn/ia9LNMAPqy
	 JdRO6iKinTzh5wpZ/JNQKzWe6CV/qui11WQVW+qHV+LohzjjkQpx/y3mf8QFG7ObcZuJz
	 3AEdBc5bYRxaG+42wtsYLAPJDpTIKuz8ePrcJHaeRSfCcqh/hXJ0OrI2jtC19GvFkbvU9
	 uF10dFyE741TTrBwo9J22gOkFGjtXL4KR4Q0qdRhqEEV12NrX39+0ik5uwkaCxDEm20WS
	 uak9dGIsVIz3IAhGW9UGyJ8j8lf11tWpJglDHjOitH08xQ0BWG4IUO+VE2zpA0Tozvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977319;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jlui9izt63qH8cpqSowphwhtFw9JdoctesS/zXJPITE=;
	b=n9/ttv1KjJsQPk8LIGBqFWwFlb5hKdl784ksKPFSh5gpkVENe/ZIYsXVHkvAx844+u05
	 8/iPA/xXhUVI34sNXu3C60IleKyMIY+pK+Xx/HvUHPxp1AylWGWOZriTkFC17aBJL8CnW
	 upcANBauIvGONgnDUUTsolHggNLFc5FFdfXnMHqomgArBhH7NrgYB3mgyDNEq9+bqghwV
	 4ubvDaBsX/f7ZvynTRpxCoM2U9MhJH8Ipb4NYfBpbJ2L2TeK8OQZt1hiQuqvjQL/AFxcv
	 m5MVKUZMpGRTpazwUbYmIfOVRVuOPk65+/7b+IYDbB9baaGk36X204wg3DOmVsBbJ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SntZATj;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFB0606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 22:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SntZATj
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id fvFzxU8kZyb4Yg82AxqnDM; Tue, 22 Dec 2026 22:08:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g829xQMu8DPUgg82AxM3I2; Tue, 22 Dec 2026 22:08:38 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b2af4e6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=-iMMPDZqwL2xpkbNqxkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jlui9izt63qH8cpqSowphwhtFw9JdoctesS/zXJPITE=; b=0SntZATjijp1iW7CbdOvsY4KVj
	lmG2QTHd2AwwQeT0hDDJaXummrcLnpxpcQNlElx3QafZD6Nndy/vlKLmFigOnWwiyddWQMxkO2G4W
	5l7bi760i8jNz/unus8aqRATJqsrblq1ag5erysqU/Xho+JSFNjyMvKkj2aIQJ4jPWk6jKyJr5XmM
	/2qZ+9eTtfAP7jvah7HLCHxf6/t+tSUo7O8E35baTclH7jT8Dvr4RoFWNwj34+hyRcgsotl/u4XZz
	f8s1OndF86kIN/Enoyj25IAn+jbIh+KmPFw1TvzlwE08FplDH5jGPeULfagTu1o6CKJdnfrUeO1ho
	goGKhCmQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35838 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg829-00000000VBP-2RSG;
	Wed, 23 Dec 2026 03:38:37 +0530
Date: Tue, 22 Dec 2026 14:08:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Brian Mak <brian@bmak.me>
Cc: sashiko-reviews@lists.linux.dev, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2 9/9] hwmon: (it87) Restore limits and settings after
 resume
Message-ID: <8d7983e2-3cc5-4163-ba86-3510940452d0@roeck-us.net>
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-10-brian@bmak.me>
 <sashiko-outbox-283427@kernel.org>
 <6e5168bd-6a23-46cd-ba28-7f7b6bf351c1@bmak.me>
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
In-Reply-To: <6e5168bd-6a23-46cd-ba28-7f7b6bf351c1@bmak.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg829-00000000VBP-2RSG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35838
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA4n4H7B+SWiPB2gxo1HFTbmsF4KgQoNnNQppPNQh97pfsw8Z6u1Pef8UPlzn/sa8wltBPVLtEiWIsbuSHgldrmXJUYO+vnVx2ejH+Wd+NidFvHflSCT
 y1l+xYUP2WG40+W7sEbP0XjKwClYgiU4NfqezwyDTeYB8oTbajUFMxL5HkQ0/gfBiryAN0YQLNXvsId3L60TIeYNHQbS86UNMbnb7AQd3ErxJOFG43eQMBdk

On Mon, Dec 21, 2026 at 03:15:37PM -0800, Brian Mak wrote:
> On 12/21/26 2:40 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] hwmon: it87_suspend() ignores ERR_PTR return from
> >    it87_update_device()
> > --
> > 
> > commit 5a8cb4b6e797570b2d20a6966756eddf670569fe
> > Author: Brian Mak <brian@bmak.me>
> > 
> > hwmon: (it87) Restore limits and settings after resume
> > 
> > This commit refreshes cached register values before suspend and writes the
> > voltage, fan, and temperature limits, temperature offsets, fan clock dividers,
> > and beep settings back to the chip on resume.
> > 
> > > diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
> > > index 972ddebccbe1f..c1e3202317e79 100644
> > > --- a/drivers/hwmon/it87.c
> > > +++ b/drivers/hwmon/it87.c
> > 
> > [ ... ]
> > 
> > > +static int it87_suspend(struct device *dev)
> > > +{
> > > +	/* Update the settings to restore on resume, see it87_resume() */
> > > +	it87_update_device(dev);
> > > +
> > > +	return 0;
> > > +}
> > 
> > [Severity: Medium]
> > Should it87_suspend() check the ERR_PTR return from it87_update_device()?
> > 
> > it87_update_device() returns ERR_PTR(-EBUSY) if it87_start_access() fails to
> > acquire the ACPI global lock or Super-I/O access, leaving cached values
> > unrefreshed and data->valid unchanged.
> > 
> > When data->valid is false (for example after set_temp() writes a temperature
> > offset), it87_resume() silently skips it87_restore_settings(), leaving user
> > limits and settings lost at their post-reset defaults.
> 
> I think this is fine. I'd rather not return out the error and abort suspend
> over this.
> 
I agree.

Guenter
