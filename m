Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505374;
	b=2tvHl1CFCRpdf4qTyPP9v92WEZ+M3OoAa51Uvuif6Bl6hofA8N29OwS+OSjrDqYD6ezA
	 IOHFoJWi3tCvhvn7mHioArrws4AfceHk9efIxRxXL5XzxEOqtQkKk0CrKzXt+JhmzUa24
	 n1NOYH2HZTtsuPzBGwGkgngzX+SQNaajTdnckEESEczMiLXqQIjsvFD9hnnt3PmbEV8Ce
	 Y0UsTz9eS0EI30SUhLEgy8BvZ8sna4FnQD2Yh3yA2s/57BDf9xd4UkJ3eoQUEssL7yQiw
	 bNdA9CG1E0hXzEryRjxekZBDlgZRZUjVP7rukLNi7GDN+wldc3JflonVIaJEVr0NIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
	b=3mMRm4LoBskOqG2QipeXUqPD5dpq3sm8p0CnXwter+nQMX3ChzG8aIAegofhvzQ/u6Zz
	 I5jCEugR6aTywRHE2y+X2KbyVLLlC41omXz/NR4jxNC9DUKOz91ZW+rhI+CiG4GsrKOQm
	 r0v4lOwor3ZJtUxNYYYtkov9M3jk08RxVyLDugZvfMKce96eL79IZ1WT2m8kQ6JAvEezt
	 tvAsLQmL+H+7tKqf2YtJXGO4lsxKg/wvxzk7sMY37+f7bznSekEczo2DpHLHcLYcyvqnl
	 E9v/5Tl8Utc9LHeydDlB44CQC0sAw7aW/hnz7YU6bWF/UMdkqsE5V2BzwN5pyCh0zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED48606A329
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED48606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHApHJt3214444
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:02:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=; b=LMzSs3QZKqe8z+02
	EQ5joH8Kg7dPuS9QyIxj2ymCLX2BzaOVKeic/Ik8uSSiHjPwQC+GJnw7clTQS4/T
	q2fcNoS49+Z2NhvyJDZC2yqFf6zhvQLD12oizxabytp9SV7DiBGTS6qvOr6Q4rIk
	ujJbJ2sAqM6jb54Umky/+LXQO7hwLEc0RTfh4fExG5FQfvkHZ7UdcLUSCvqrhwzj
	oT4dESL33VClF4B8u8x7NORMNdguOuzKzghWw48867Mf7wfPwC+/F4L9SswmVEjf
	VZ0VlzMRw4lXzr3/horHxKDiAzZ6kiQRFy7yEbp9cn2Wr+Ae+I3gIbSUeWIplpUe
	0V2Cqg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3kcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 11:02:52 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so12284241.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 03:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505372; x=1798110172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=XbiSZLfqMIV1sjrOTI0kgSzcN8EJbeU3KyX6IV1+tscJAgbTbHqBTew6UNEA9JSDCb
         7qf3MPTuMMO4yOR12iQ0D/+3txZbo9i1cDhwb2bN2qlylrBlCGel5w2/r/ZC4VVbG9Y0
         GoNrf/GbyK2JR4NEmOg0YC5VbWGsvIyNJu4SAXFVlF05pYHycT85QL/gZUMQCveusiBW
         WApVAAifrao5JVxK1id6S/KhZ0eFWNZ9NrU/H04FYlivOir83ugkmiFhqTnZ6BnGJlWv
         086SvO9QRE3RwNgW+M5KIJf2ifnK71nJpjH5A0BsJe21BpQHHiRkreuhT5O8MICojK/Q
         xvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505372; x=1798110172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=VdjMfF9sby/t+1TfJmGsC/iOCoxJ6+4CVq7UTdLegA+hqvkKbVKWV/iwrn03H4SbG1
         dPbtKem1cgNb7hc/q9qujBeIzjp7eAzbH/L0mrG40NJow+2c5jHGLnJdzHOcCCka3Ew6
         DXQzxYwtC9PJWAbRKcbEn5QZ/2BUTuOAW+YqONTqfh8+oMIATF4yOYZzLCpdEHQm6MrS
         /UbePto1fPqapP9oQbOrGr8RIEyzjPSZRCuQHekcBFxUWOCLRxsPafMJOV8vkPoGfmBm
         /9dXB2VTjEWRE/mTFhoYb/j1uUkPGJQf8YTbpKDTuGfaRW0fWWG4YTFjbNUWofNJ/j/p
         eUlQ==
X-Gm-Message-State: AB4q+uE5bgv4P7Q40SoswrNpft6iiwBpH4qDBvJhklVYJ2y+NwUbbZnt
	FVRKcV2s1XGBealAOqyseFMlyk2ym6uLHHiTPndJhfHfU/LmU+ffVcPZBD/8crJOJl82o2fUIgy
	dXWZzHutprXlnfAkLkkF9qRLJHLxm0KNGI/LmUUBEOfhxyGXae/ffTOrD2qOre61DJw==
X-Gm-Gg: AZFdTZfKDiwRODEoVgo+onE2ERqxmDOnK9VGUFBbYQUNEPSLOg+xY+gz52waYZ2tBWm
	Vehe9djomKlh9Z8qBv7L6hq17UMCLj89gE3Rh1GzemWTOiUjo+hTrZ28f1DV56GnMrOjMF27u6C
	lzFxw7DTb3mp1gTcnRTqexyVwFNrWKhOiT9cql9six2nu2mZ9QSmoRLb0LgxYguU6HLrkQFIlME
	3G2FtHuQG0l0eA7Cs1C+barv1nyaICrr2L4geyFxLLN2B1j+uCOOJsk2ijVHeE928o2yIIA4OTe
	vB1gaY79wwGeaxtJpBiKM8BGqDgBbVSqQo/u8B0+XCI5EqbUmrjj34EWZZ/Lf12qeVJqNQJa+vW
	InzWCl1XV3WC8iwl7ORV2xXdUHYwxh3XGRZqZDmd7hmniJab+GtCdG9yn+MfHKPfiOdGkOXUfNF
	Y3SXa28Q==
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245350e0c.5.1797505372157;
        Thu, 17 Dec 2026 03:02:52 -0800 (PST)
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245316e0c.5.1797505371624;
        Thu, 17 Dec 2026 03:02:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm165025266b.10.2026.12.17.03.02.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:02:50 -0800 (PST)
Message-ID: <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:02:45 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23c15c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=hG5dBH4lKWRV_VhdSXYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: Bc9EQFmnKYfouJRPP1W4MJgcT6whe--Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX/jDMjIeZE9uR
 YPu0aWRjeUWLEbIxD/2vuwyEznXz6h1JF8WATpF2sLun/aMZkRSqvqvhrvmcW8ApIPzkUFlCEra
 jOSnw7OE5UCsjCdoNasAbdRcaNDNNKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX7zq+kKbbp1Rp
 ZnIx7EBYhXZj/B5DY++L3tcrU0ftPqXC3NquhAdLPaKHr3dMy8XQd+UeXzgo2TQ2wL+0E+iYN0F
 1cl0b562WmaAoyj9XB7TdUEe9f1hRHXss0wU2cfhptns92PC27UF/oyX5UTNuGo/PP5vIenUQAH
 ZlozFRJM2HEi8GLzHSZPh0FDZGH8DoqGILaocDp/24i1ncHZNBSDHSwP4JX4roJj+1ibuy3MhC0
 pP7sCGkgv+RL/XxgF49bZEShS8+9iW0lX5WArcoxxeQFW9BEXw/OYKsGMbZ5VTPSmBxg9pbmTF4
 Zo/OI0tkIKN1+a//OIRw+8vDElFkW6cgLdUoTQGBWFiENuKh0XhkkBqYvYzXtFpb356AEHwgQzg
 ChJ/TyfWiNOfcnZzntIfRpdNjmZCYUtrZuEAiap8wtwHp4PXX0Oo3V8nPuK85928f88xDFdFsu0
 Xw2aHzf3AOB1ab+CEhA==
X-Proofpoint-ORIG-GUID: Bc9EQFmnKYfouJRPP1W4MJgcT6whe--Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170043

On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> 
> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>> hardware monitor. The driver exposes battery voltage and current
>>> monitoring through hwmon interface.

[...]

>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>> +               u32 attr, int channel, long val)
>>
>> Do we expect userland to program these, or are the default limits
>> sensible?
> 
> There are some usecases where userspace needs to modify these settings
> like in different ambient condition.

Can you elaborate more? You're adding an interface to let one
completely reshuffle these settings, so it'd make sense to give
some background

Konrad
