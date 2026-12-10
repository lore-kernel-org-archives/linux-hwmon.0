Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936249;
	b=eQgMX2BhpUfbh8o9ZmaUfoPw78vg5TxUINGmI52alchEZQMovurbyhJyZynV1+rxTEkP
	 kDZJhKvuK9hHjmFMblEMKqZKwWl7aPX3u6bvdsAwN8hlstV6YoXxsnZ4BrufTIKQVBOfd
	 JepfUHD1aBhBZUyYAXLIgXC6N6I7NiKuaGo7PhTOPlKqd4QAeRZItpwBpC/YznEZJyWl8
	 GZ5zGkmv7jZEPl0mQvEFPsXPvKFqImZs/tEN/iitMhcuPeeMdBjaP1I2x96JzsYHaqS8b
	 Ttkuevqm/X4JrbneG8Tuv5nxmJB9jdzxXvkGRhoTV7HgyP855KdwHHuwB1HGdXc7LeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936249;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=smwV2ngIsxtlptrNL60LvvgAFudoacoBxVDdIBXcWrI=;
	b=EtWSTc8PzrsP9e3wi1/XyRA7Xvlo1c2Jh6vxG60WBqgGlABlBpMdTZnJeSjsyFz3a/dC
	 XW0pAX5LyRD7uo3o4lf7Jv45laci0K33EJKXoTQl5nPEwbvdNV3aOBLH9REemOiN20PSd
	 SMuwBrCoqG4Yo4sfF4J4SntIAtQJxAwnr3b1fEaw8gSzR8PZK7PtuM5B/u7/K+Rhj9xYU
	 9JfEdYwwYrQ3gT6Gm36EKezoDJds+5BwEa5kV3T+zUhpuhp1C8DknMfM6rPFnuS1FuT5P
	 lEOFj68mxSOQriDvqo7IYiqICzY+fGgtS3l6uVSv3n4OeCssUOD48c6sew+iR7vBaRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eQM9qDQc;
	arc=none smtp.remote-ip=212.27.42.4
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E621606A31A;
	Thu, 10 Dec 2026 20:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E621606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=eQM9qDQc
Received: from L30177.local (unknown [78.240.67.153])
	(Authenticated sender: vjardin@free.fr)
	by smtp4-g21.free.fr (Postfix) with ESMTPSA id B28BC19F5C6;
	Thu, 10 Dec 2026 21:57:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796936240;
	bh=smwV2ngIsxtlptrNL60LvvgAFudoacoBxVDdIBXcWrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eQM9qDQcSarmDBJRKS2Ken0eRF7Z0w9nS53cF5278RZnneG6JGA7EWLSdPgrs8Grx
	 hSavBaQOJOs3kbm0oSX1BEKgsAgcPBaAnNHjd8DHTfmPd3d/Rc6v3g1NEZGgvAzMQt
	 Xhzvn+ViDtb05NdVqzfBqSsolVghvFNNqCrZbjJ4g+LRQsPJaKm4UBg4XCI2sNL2/T
	 mTK/fFFNeNR2+uvxbR/AYSN60OLgk+Sd0dFSipbkU111KI1ZRDiuvNuEH4OFl8Rx+B
	 fzmYAumLNRLgMHxZnXyyaLZiyyqAKpnAQGKjuzEmbnKkJo+RcA+4UhUJ+n5BKiLfCA
	 sZPlJOj7DAnqg==
Date: Thu, 10 Dec 2026 21:57:04 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Debjit Ghosh <dghosh@juniper.net>, Rob Herring <robh@kernel.org>,
	Charles Hsu <ythsu0511@gmail.com>,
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
Message-ID: <axsSIIWM8T2QKXHD@L30177.local>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-3-dghosh@juniper.net>
 <bdf866d3-8922-43ee-9418-b4965c7ccaec@roeck-us.net>
 <FDB3E422-F9BD-410B-9594-1E8307B3A94B@juniper.net>
 <ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us.net>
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
In-Reply-To: <ab4ad7d2-edba-4309-866f-ac7030749e05@roeck-us.net>

Hi Guenter,

> How about MPQ8645 ?

I'll get back on a board early january, I'll check it and provide
a fix accordingly for the MPQ8646.

best regards,
