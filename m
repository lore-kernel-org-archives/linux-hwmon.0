Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095913;
	b=R4RQFHvVJ0x3RyDvCIcFovnOfBth9oh/xpuxXJEURvutylRMjZGvTQhOROLPqM250H/a
	 f1eQ7/TBNTmadaDi0HXmEhym/5Peli8zO13iDgiWBOAKhTYtmaNsT/RxVd7IDCTijxGoI
	 ZJwO1juWr2bsDz/+NZKrYU+B6adA36FTy2i2sfHcoadRZrqmJ3Qg4+0QIH/XX9n1pAOwW
	 BeRyamWzSb6xSNzFZMKBD2ybba/T+jCghKqZfPly3SxFDaxaGxcu0rv3oIgXOu0992nbv
	 O702GKh42u/qJtOJlhYQUrGvK+HpMzX1oGyvkB9z7fAo5UZpLPtojiQ4NZYTLLlucVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095913;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=TFCkIRON9Q9M0CCS/9sb49RN5G0G0dd5CNC+BG71A7I=;
	b=kOO/gUgJrzU0k5QMf8g2lGRXUFeavxHvSQeDImsUXdBExVc7WosLbND+Ibp/MZPGzhhM
	 EfEZgT3h8UM6NFSE4+GnqsMNZjJKWQqSPaBG34mfIoVw1HvGi9xYc7sgvq/NqN/RET+N/
	 4OLw3H88by01TIdiwYlvOq2sNhl0bj2k1MGIjZ+uABfq7sMgAVkFCru15t09QZSaoKsxc
	 N3e3rrLd1RlHjH9AOCgEkDwT0x3Sy4b08GqvSpVeFJlXZQmIhN+F+veKfFRswkEeB5J94
	 lK1f69E9un7ojb/WF0GFNt567HCdemvTWi+0juRCw46j9SdtzatQpRJKnoU42gkwnHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=titg73Uc;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32052606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32052606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=titg73Uc
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cNcKxd34NV16IcQjwxUVkv; Sat, 12 Dec 2026 17:18:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQjvx2r4f2M28cQjwx0GYH; Sat, 12 Dec 2026 17:18:32 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1d81e8
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=_jlGtV7tAAAA:8 a=pGLkceISAAAA:8 a=hmhv6PKXBbWYU2HFYpMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=TFCkIRON9Q9M0CCS/9sb49RN5G0G0dd5CNC+BG71A7I=; b=titg73UcR5NZ
	gfxCbUvSgKskjgBEc9RdZ8HgyjNX4iiyE/EDiNl9XRZKdfvHhz/cE2fSJM/33AJ8cy8Li5WRz7PzW
	3n1KE32r1tsu2x5u5F22IakpyKMGOPRPAcqghYTFFSpRIQTSCZLj7Nh2WVXgmT2hNHC+u+PUwxCxP
	RpKrfZS00PBrrUrwN8Tin+wQsBWj1J7DBOjBr8nYk13AM/znZrWkjYtNkNpO44//gXGrCaCOeb0Zg
	asGRX8/NbxrozUIePqCzy3BX2OBaLbKBBADlCBbYDv8ISRoba2KxCCG11bqv5qTrZ+wQIPJ/Zkcd3
	aLx2/IF3zNhxgAtcTbO0Zw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56836 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQjv-00000001EWm-2FE2;
	Sat, 12 Dec 2026 22:48:31 +0530
Date: Sat, 12 Dec 2026 09:18:30 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Asaf Nuri =?utf-8?Q?Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: jm5905938@gmail.com, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Change my coretemp entry from reviewer to
 maintainer
Message-ID: <71765ea5-8f55-4661-98ce-c33896630e1f@roeck-us.net>
References: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
 <20261211211400.537276-1-asafbertizlioglu@gmail.com>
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
In-Reply-To: <20261211211400.537276-1-asafbertizlioglu@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQjv-00000001EWm-2FE2
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56836
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDZ5JhCSGUbqj0jxJrgN5Spg1mgHXKK1vJHvn9Fxaiyjbl67PYwSa9/WGafrAt/SmwjmOVhrjrbmbWUzyoJeh3w5Wurl2oeFoikXNX9lfwUBM1iKa2Gu
 8stYCgC6s57XVw7h+y63FhFb2nAKulVWXuhd2F9h1fxStzpqIIpXj9HHUWVRJDYAVgxIzHnUNupsCc9s1b/BtpxOmT0eOw+OJFoxrRkS8SZa2RI+RIboaGPS

On Sat, Dec 12, 2026 at 12:14:00AM +0300, Asaf Nuri Bertizlioğlu wrote:
> Guenter invited me to add myself as a coretemp maintainer when he
> applied Aveline's maintainer patch. Change my entry from R: to M: so
> that I can help maintain the driver alongside Aveline.
> 
> This changelog was drafted with an LLM-based coding assistant and
> reviewed by me.
> 
> Link: https://lore.kernel.org/linux-hwmon/bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net/
> Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Applied.

thanks,
Guenter
