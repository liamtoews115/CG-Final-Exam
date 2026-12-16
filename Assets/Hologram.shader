Shader "Liam/Hologram"
{
    Properties
    {
        _MainTex ("Main Texture", 2D) = "white" {}  
        _LineColor ("Line Color", Color) = (0, 1, 1, 1)  
        _LineSpeed ("Line Speed", Float) = 1.0  
        _LineFrequency ("Line Frequency", Float) = 10.0  
        _Transparency ("Transparency", Range(0, 1)) = 0.5 
        
        _FresnelColor ("Fresnel Color", Color) = (0, 0.8, 1, 1) 
        _RimIntensity ("Rim Intensity", Float) = 1.5  
        _FresnelPower ("Fresnel Power", Range(1, 5)) = 2.0  
    }

    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue"="Transparent" "RenderPipeline" = "UniversalPipeline" }
        
        Blend SrcAlpha OneMinusSrcAlpha
        
        Pass
        {
            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes
            {
                float4 positionOS   : POSITION;
                float3 NormalOS     : NORMAL;
                float2 uv           : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionHCS  : SV_POSITION; 
                float2 uv           : TEXCOORD0;
                float3 normalWS     : TEXCOORD1;    
                float3 viewDirWS    : TEXCOORD2;    
                float2 positionOS   : TEXCOORD3;    
            };
            
            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);
            float4 _MainTex_ST;            
            
            float4 _LineColor;
            float _LineSpeed;
            float _LineFrequency;
            float _Transparency;
            
            float4 _FresnelColor;
            float _RimIntensity;
            float _FresnelPower;

            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                OUT.positionHCS = TransformObjectToHClip(IN.positionOS.xyz);
                OUT.positionOS = IN.positionOS.xyz;
                OUT.normalWS = normalize(TransformObjectToWorldNormal(IN.NormalOS));
                
                OUT.viewDirWS = normalize(GetWorldSpaceViewDir(IN.positionOS.xyz));

                OUT.uv = TRANSFORM_TEX(IN.uv,_MainTex);

                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                half4 texColor = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, IN.uv);

                
                half3 normalWS = normalize(IN.normalWS);
                half3 viewDirWS = normalize(IN.viewDirWS);
                half fresnel = pow(1.0 - saturate(dot(viewDirWS, normalWS)), _FresnelPower);
                half3 fresnelColor = _FresnelColor.rgb * fresnel * _RimIntensity;
                
                float lineValue = sin(IN.positionOS.y * _LineFrequency + sin(_Time.y) * _LineSpeed);
                float lineValue2 = sin(IN.positionOS.y * _LineFrequency - sin(_Time.y) * _LineSpeed);
                half3 lineColor = _LineColor.rgb * step(0.5, lineValue);  
                half3 lineColor2 = _LineColor.rgb * step(0.5, lineValue2);  
                
                half3 finalColor = texColor.rgb + fresnelColor + lineColor + lineColor2;
                
                return half4(finalColor, _Transparency);
            }
            ENDHLSL
        }
    }
}
